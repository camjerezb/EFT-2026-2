# TODO (IL2.3 - IE2.3.1): Configura y activa el backend remoto S3 para almacenar el estado de RutaSur Logística.
# Recuerda crear primero el bucket S3 (o usar uno existente en tu cuenta AWS) y luego ejecutar:
#   terraform init -migrate-state

# terraform {
#   backend "s3" {
#     bucket  = "tfstate-rutasur-logistica-gi"
#     key     = "rutasur-logistica/terraform.tfstate"
#     region  = "us-east-1"
#     encrypt = true
#   }
# }
