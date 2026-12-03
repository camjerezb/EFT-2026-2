# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "cineandes-stream-vpc-mp"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "cineandes-stream-igw-mp"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.60.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "cineandes-stream-public-a-mp"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_catalog_web" {
  name        = "cineandes-stream-sg_catalog_web-mp"
  description = "Acceso HTTP catálogo CineAndes"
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
    Name = "cineandes-stream-sg_catalog_web-mp"
  }
}

resource "aws_security_group" "sg_transcoder_api" {
  name        = "cineandes-stream-sg_transcoder_api-mp"
  description = "API de cola de transcodificación CineAndes"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto secundario"
    from_port   = 9000
    to_port     = 9000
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
    Name = "cineandes-stream-sg_transcoder_api-mp"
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
  vpc_security_group_ids = [aws_security_group.sg_catalog_web.id]

  tags = {
    Name = "cineandes-catalog-mp"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

resource "aws_s3_bucket" "posters_media" {
  bucket = "cineandes_posters_${var.student_initials}" # <- Guion bajo inválido en S3
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/vpc/aws
# ==============================================================================
