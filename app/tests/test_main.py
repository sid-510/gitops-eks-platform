from fastapi.testclient import TestClient
from prometheus_client import REGISTRY

from demo_app.main import app

client = TestClient(app)


def count(status: str, path: str = "/") -> float:
    value = REGISTRY.get_sample_value(
        "http_requests_total", {"method": "GET", "path": path, "status": status}
    )
    return value or 0.0


def test_root_returns_200_when_error_rate_is_zero(monkeypatch):
    monkeypatch.setenv("ERROR_RATE", "0")
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["message"] == "hello from demo-app"


def test_root_returns_500_when_error_rate_is_one(monkeypatch):
    monkeypatch.setenv("ERROR_RATE", "1")
    response = client.get("/")
    assert response.status_code == 500
    assert response.json()["error"] == "injected failure"


def test_invalid_error_rate_is_treated_as_zero(monkeypatch):
    monkeypatch.setenv("ERROR_RATE", "not-a-number")
    assert client.get("/").status_code == 200


def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_metrics_counts_2xx_and_5xx_separately(monkeypatch):
    ok_before, err_before = count("200"), count("500")

    monkeypatch.setenv("ERROR_RATE", "0")
    for _ in range(3):
        client.get("/")
    monkeypatch.setenv("ERROR_RATE", "1")
    for _ in range(2):
        client.get("/")

    assert count("200") - ok_before == 3
    assert count("500") - err_before == 2

    body = client.get("/metrics").text
    assert 'http_requests_total{method="GET",path="/",status="200"}' in body
    assert 'http_requests_total{method="GET",path="/",status="500"}' in body


def test_health_and_metrics_are_not_counted():
    before = count("200", "/health")
    client.get("/health")
    client.get("/metrics")
    assert count("200", "/health") == before
    assert count("200", "/metrics") == 0.0