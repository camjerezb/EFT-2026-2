output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.main.id
}

# BUG INTENCIONAL: La subred se llama public_b, no public_2
output "subnet_b_id" {
  description = "ID de la subred pública B"
  value       = aws_subnet.public_2.id
}
