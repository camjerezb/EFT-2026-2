# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "medicloud-his-vpc-cm"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "medicloud-his-igw-cm"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.20.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "medicloud-his-public-a-cm"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_portal_medico" {
  name        = "medicloud-his-sg_portal_medico-cm"
  description = "Acceso HTTPS al portal clínico MediCloud"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto principal"
    from_port   = 443
    to_port     = 443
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
    Name = "medicloud-his-sg_portal_medico-cm"
  }
}

resource "aws_security_group" "sg_telemed_api" {
  name        = "medicloud-his-sg_telemed_api-cm"
  description = "Acceso API de videoconsulta MediCloud"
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
    Name = "medicloud-his-sg_telemed_api-cm"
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
  vpc_security_group_ids = [aws_security_group.sg_portal_medico.id]

  tags = {
    Name = "medicloud-portal-cm"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

# TODO (IL3.1): Agrega un recurso aws_db_instance (PostgreSQL) asociado a una subred privada o subnet group.
# BUG INTENCIONAL 1: El bloque de reglas de egress en 'sg_portal_medico' tiene protocol = "tcp" con puerto 0 (inconsistente).
# BUG INTENCIONAL 2: El bucket S3 de recetas tiene un nombre sin sufijo único global.
resource "aws_s3_bucket" "recetas" {
  bucket = "medicloud-recetas-storage"

  tags = {
    Name = "MediCloud Recetas"
  }
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/security-group/aws
# ==============================================================================
