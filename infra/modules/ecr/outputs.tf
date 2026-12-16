output "repository_url" {
  description = "Full image URL without the tag, used by CI and the Helm chart."
  value       = aws_ecr_repository.this.repository_url
}

output "repository_arn" {
  description = "Used in Phase 3 to scope the CI role's push permission to this one repo."
  value       = aws_ecr_repository.this.arn
}

output "repository_name" {
  value = aws_ecr_repository.this.name
}