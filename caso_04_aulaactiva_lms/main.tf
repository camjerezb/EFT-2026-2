# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "aulaactiva-lms-vpc-jc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "aulaactiva-lms-igw-jc"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.40.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "aulaactiva-lms-public-a-jc"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_lms_frontend" {
  name        = "aulaactiva-lms-sg_lms_frontend-jc"
  description = "Acceso web alumnos AulaActiva"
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
    Name = "aulaactiva-lms-sg_lms_frontend-jc"
  }
}

resource "aws_security_group" "sg_media_worker" {
  name        = "aulaactiva-lms-sg_media_worker-jc"
  description = "Servicio de procesamiento de video AulaActiva"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto secundario"
    from_port   = 8081
    to_port     = 8081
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
    Name = "aulaactiva-lms-sg_media_worker-jc"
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
  vpc_security_group_ids = [aws_security_group.sg_lms_frontend.id]

  tags = {
    Name = "aulaactiva-lms-jc"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

# BUG INTENCIONAL 1: Tipo de instancia inválido ('t2.nanox' no existe en AWS).
# TODO (IL3.1): Migra este bucket al módulo público terraform-aws-modules/s3-bucket/aws.
resource "aws_s3_bucket" "clases_grabadas" {
  bucket = "AulaActiva-Clases-${var.student_initials}" # <- Mayúsculas no permitidas en S3
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/s3-bucket/aws
# ==============================================================================
