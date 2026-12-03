# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "voltgrid-energia-vpc-mpi"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "voltgrid-energia-igw-mpi"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.70.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "voltgrid-energia-public-a-mpi"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_scada_api" {
  name        = "voltgrid-energia-sg_scada_api-mpi"
  description = "API de telemetría SCADA VoltGrid"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto principal"
    from_port   = 8080
    to_port     = 8080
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
    Name = "voltgrid-energia-sg_scada_api-mpi"
  }
}

resource "aws_security_group" "sg_analytics_web" {
  name        = "voltgrid-energia-sg_analytics_web-mpi"
  description = "Portal de analítica energética VoltGrid"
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
    Name = "voltgrid-energia-sg_analytics_web-mpi"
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
  vpc_security_group_ids = [aws_security_group.sg_inexistente.id]

  tags = {
    Name = "voltgrid-scada-mpi"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

# BUG INTENCIONAL: Falta asociar la VPC en el bucket o hay un argumento inexistente 'enable_versioning' directo en aws_s3_bucket.
resource "aws_s3_bucket" "telemetry_logs" {
  bucket = "voltgrid-logs-${var.student_initials}"

  tags = {
    Name = "VoltGrid Telemetry Logs"
  }
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/security-group/aws
# ==============================================================================
