output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.lab2.name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = aws_eks_cluster.lab2.endpoint
  sensitive   = true
}

output "ecr_repository_url" {
  description = "ECR repository URL for the application image"
  value       = aws_ecr_repository.lab2_app.repository_url
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.lab2.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}
