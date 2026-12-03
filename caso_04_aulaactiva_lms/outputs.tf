output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

output "app_instance_id" {
  description = "ID de la instancia principal"
  value       = aws_instance.app.id
}
