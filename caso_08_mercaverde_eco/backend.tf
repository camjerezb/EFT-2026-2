# TODO (IL2.3 - IE2.3.1): Configura y activa el backend remoto S3 para almacenar el estado de MercaVerde Eco.
# Recuerda crear primero el bucket S3 (o usar uno existente en tu cuenta AWS) y luego ejecutar:
#   terraform init -migrate-state

# terraform {
#   backend "s3" {
#     bucket  = "tfstate-mercaverde-eco-mg"
#     key     = "mercaverde-eco/terraform.tfstate"
#     region  = "us-west-2"
#     encrypt = true
#   }
# }
