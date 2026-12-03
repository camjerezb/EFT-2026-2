output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

# BUG INTENCIONAL: El atributo correcto es private_dns, no private_dns_name
output "collector_private_dns" {
  description = "DNS privado del nodo recolector"
  value       = aws_instance.app.private_dns_name
}
