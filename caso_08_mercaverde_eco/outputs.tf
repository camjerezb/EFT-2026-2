output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

# BUG INTENCIONAL: El recurso se llama aws_instance.app, no shop
output "instance_id" {
  description = "ID de la instancia principal"
  value       = aws_instance.shop.id
}
