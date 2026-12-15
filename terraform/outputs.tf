
output "vpc_id" {
  description = "DeployGuard VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "ecr_repository_url" {
  description = "DeployGuard container registry URL"
  value       = aws_ecr_repository.deployguard.repository_url
}
