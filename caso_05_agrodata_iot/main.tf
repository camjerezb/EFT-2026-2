# ==============================================================================
# Red Base (VPC y Subredes)
# ==============================================================================

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "agrodata-iot-vpc-ke"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "agrodata-iot-igw-ke"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.50.1.0/24"
  map_public_ip_on_launch = true
  # TODO (IL3.1 / I5.2): Usa data.aws_availability_zones y element() o cidrsubnet()

  tags = {
    Name = "agrodata-iot-public-a-ke"
  }
}

# ==============================================================================
# Security Groups Repetitivos (Candidato a Refactorización en Ítem II)
# TODO (Ítem II): Extrae estos dos bloques repetitivos a ./modules/security_group
# ==============================================================================

resource "aws_security_group" "sg_mqtt_broker" {
  name        = "agrodata-iot-sg_mqtt_broker-ke"
  description = "Puerto MQTT para sensores agrícolas AgroData"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Puerto principal"
    from_port   = 1883
    to_port     = 1883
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
    Name = "agrodata-iot-sg_mqtt_broker-ke"
  }
}

resource "aws_security_group" "sg_dashboard_web" {
  name        = "agrodata-iot-sg_dashboard_web-ke"
  description = "Dashboard web de monitoreo AgroData"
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
    Name = "agrodata-iot-sg_dashboard_web-ke"
  }
}

# ==============================================================================
# Instancia Principal
# BUG INTENCIONAL: Reemplaza la AMI hardcodeada por data.aws_ami.amazon_linux.id
# ==============================================================================

resource "aws_instance" "app" {
  ami                    = "ami-00000000invalid"
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_missing.id
  vpc_security_group_ids = [aws_security_group.sg_mqtt_broker.id]

  tags = {
    Name = "agrodata-collector-ke"
  }
}

# ==============================================================================
# Almacenamiento y Recursos Adicionales
# ==============================================================================

# BUG INTENCIONAL 1: El recurso de Security Group usa un puerto fuera de rango (70000) si se habilita.
# TODO (IL3.1): Agrega un recurso aws_s3_bucket o aws_db_instance para persistir lecturas históricas.
resource "aws_s3_bucket" "lecturas_iot" {
  bucket = "agrodata-iot-lecturas-${var.student_initials}"
  tags = {
    Name = "AgroData Lecturas"
  }
}


# ==============================================================================
# TODO (IL4.1): Integra aquí el módulo público terraform-aws-modules/ec2-instance/aws
# ==============================================================================
