"""A small web service for demonstrating canary releases.

Set ERROR_RATE (0.0 to 1.0) to make that share of requests to / return HTTP 500.
That lets us ship a "bad" version on purpose and watch Argo Rollouts abort it.
"""

import os
import random
import time

from fastapi import FastAPI, Request, Response
from fastapi.responses import JSONResponse
from prometheus_client import CONTENT_TYPE_LATEST, Counter, Histogram, generate_latest

APP_VERSION = os.getenv("APP_VERSION", "dev")

# Probes and scrapes are not user traffic, so they don't count towards the error rate.
UNTRACKED_PATHS = {"/health", "/metrics"}

REQUESTS = Counter(
    "http_requests_total",
    "HTTP requests by method, route and status code.",
    ["method", "path", "status"],
)
LATENCY = Histogram(
    "http_request_duration_seconds",
    "HTTP request latency in seconds.",
    ["method", "path"],
)

app = FastAPI(title="demo-app", version=APP_VERSION)


def error_rate() -> float:
    """Read ERROR_RATE on every request, clamped to 0..1. Bad values mean 0."""
    try:
        value = float(os.getenv("ERROR_RATE", "0"))
    except ValueError:
        return 0.0
    return min(max(value, 0.0), 1.0)


@app.middleware("http")
async def record_metrics(request: Request, call_next):
    if request.url.path in UNTRACKED_PATHS:
        return await call_next(request)

    start = time.perf_counter()
    response = await call_next(request)

    # Use the route template (e.g. /items/{id}), not the raw URL, to keep label values few.
    route = request.scope.get("route")
    path = route.path if route else "unmatched"

    REQUESTS.labels(request.method, path, str(response.status_code)).inc()
    LATENCY.labels(request.method, path).observe(time.perf_counter() - start)
    return response


@app.get("/")
def root():
    if random.random() < error_rate():
        return JSONResponse(
            status_code=500,
            content={"error": "injected failure", "version": APP_VERSION},
        )
    return {"message": "hello from demo-app", "version": APP_VERSION}


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/metrics")
def metrics():
    return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)