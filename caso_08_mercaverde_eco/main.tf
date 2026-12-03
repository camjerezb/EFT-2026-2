# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "mercaverde-eco-vpc-mg"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "mercaverde-eco-igw-mg"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.80.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "mercaverde-eco-public-a-mg"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_storefront" {
  name        = "mercaverde-eco-sg_storefront-mg"
  description = "Tienda web MercaVerde Eco"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto principal"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mercaverde-eco-sg_storefront-mg"
  }
}

resource "aws_security_group" "sg_checkout_api" {
  name        = "mercaverde-eco-sg_checkout_api-mg"
  description = "Servicio de checkout y trazabilidad MercaVerde"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto secundario"
    from_port   = 8443
    to_port     = 8443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mercaverde-eco-sg_checkout_api-mg"
  }
}

# ==============================================================================
# Instancia Principal
# BUG INTENCIONAL: Reemplaza la AMI hardcodeada por data.aws_ami.amazon_linux.id
# ==============================================================================

resource "aws_instance" "app" {
  ami                    = "ami-00000000invalid"
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.sg_storefront.id]

  tags = {
    Name = "mercaverde-shop-mg"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

resource "aws_s3_bucket" "catalogo_img" {
  bucket = "MercaVerde-Catalogo-${var.student_initials}" # <- Mayúsculas inválidas en S3
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/s3-bucket/aws
# ==============================================================================
