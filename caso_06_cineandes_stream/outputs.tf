output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

# BUG INTENCIONAL: La variable se llama var.region, no var.aws_region
output "deployed_region" {
  description = "Región de despliegue"
  value       = var.aws_region
}
