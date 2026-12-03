# BUG INTENCIONAL: El recurso se llama aws_vpc.main, no aws_vpc.voltgrid
output "vpc_id" {
  description = "ID de la VPC principal"
  value       = aws_vpc.voltgrid.id
}
