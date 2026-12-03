# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "rutasur-logistica-vpc-gi"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rutasur-logistica-igw-gi"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.30.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "rutasur-logistica-public-a-gi"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_tracking_ingest" {
  name        = "rutasur-logistica-sg_tracking_ingest-gi"
  description = "Ingesta de telemetría GPS RutaSur"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto principal"
    from_port   = 5000
    to_port     = 5000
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
    Name = "rutasur-logistica-sg_tracking_ingest-gi"
  }
}

resource "aws_security_group" "sg_dispatch_web" {
  name        = "rutasur-logistica-sg_dispatch_web-gi"
  description = "Panel web de despacho RutaSur"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto secundario"
    from_port   = 80
    to_port     = 80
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
    Name = "rutasur-logistica-sg_dispatch_web-gi"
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
  vpc_security_group_ids = [aws_security_group.sg_tracking_ingest.id]

  tags = {
    Name = "rutasur-tracker-gi"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

# BUG INTENCIONAL 1: El recurso aws_subnet.public_b usa el mismo CIDR que public_a (colisión de subredes).
resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.30.1.0/24" # <- Mismo CIDR que public_a!
  map_public_ip_on_launch = true

  tags = {
    Name = "RutaSur Public B"
  }
}

resource "aws_s3_bucket" "manifiestos" {
  bucket = "rutasur-manifiestos-${var.student_initials}-dev"
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/vpc/aws
# ==============================================================================
