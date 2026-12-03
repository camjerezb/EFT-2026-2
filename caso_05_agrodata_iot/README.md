# Examen Final Transversal (EFT) — Caso 05: AgroData IoT

- **Estudiante asignado(a):** Katherinne Espina (`ke`)
- **Asignatura:** AUY1103 — Infraestructura como Código I (Duoc UC)
- **Dominio del proyecto:** Monitoreo de sensores agrícolas, riego automatizado y clima
- **Región AWS base:** `us-west-2`

---

## 🎯 Objetivo del Caso

Recibes el código base de infraestructura de **AgroData IoT** en un estado **parcial y con errores intencionales**. Deberás completar, depurar, modularizar y mejorar el proyecto siguiendo las instrucciones de la **Evaluación Final Transversal (`EFT225_AUY1103_Estudiante.pdf`)**.

---

## 🐛 Ítem I — Tareas de Depuración, Backend, Data Sources y Módulos

1. **Depuración (IL3.3):**
   Al ejecutar `terraform validate` y `terraform plan`, encontrarás errores intencionales que debes diagnosticar y corregir:
   - En `main.tf`, `aws_instance.app` tiene `ami = "ami-00000000invalid"` y `subnet_id` apunta a `aws_subnet.public_missing.id` (recurso inexistente).
   - En `outputs.tf`, se intenta exportar `aws_instance.app.private_dns_name` (el atributo correcto es `private_dns`).

2. **Backend Remoto y Manejo de Estado (IL2.3):**
   - Revisa `backend.tf`, crea un bucket S3 para el estado remoto (o utiliza el proporcionado en tu cuenta AWS) y **activa el bloque `backend "s3"`**.
   - Ejecuta `terraform init -migrate-state` y verifica la integridad del estado.
   - Simula o resuelve una discrepancia de estado (drift) usando `terraform plan` / `terraform refresh` / `terraform apply` o `terraform state`.

3. **Data Sources y Recursos (IL3.1):**
   - Completa `data.tf` agregando `data "aws_ami"` (Amazon Linux 2023 o Ubuntu) y `data "aws_availability_zones"`, y utilízalos en `main.tf` en reemplazo de valores fijos.
   - Completa los recursos faltantes o `TODO` indicados en `main.tf`.

4. **Módulo del Registro Público (IL4.1):**
   - Selecciona e integra el módulo público **`terraform-aws-modules/ec2-instance/aws`** desde `registry.terraform.io` para desplegar el nodo recolector IoT con un módulo validado del registro público.

---

## 🔧 Ítem II — Funciones Internas, Condicionales y Refactorización

1. **Funciones Internas y Condicionales (I5.2):**
   - Aplica **al menos dos funciones internas** de Terraform (`lower()`, `format()`, `join()`, `merge()`, `lookup()`, `cidrsubnet()`, `element()`, etc.) para normalizar nombres, construir etiquetas o calcular subredes.
   - Agrega una variable `ambiente` (`"dev"` / `"prod"`) y aplica **expresiones condicionales** (ej. tamaño de instancia dinámico según ambiente, o feature flag `count = var.habilitar_... ? 1 : 0`).

2. **Mejora y Refactorización (Ítem II):**
   - Parametriza valores fijos como el tamaño de las instancias, la región de despliegue y las políticas de seguridad.
   - **Refactoriza los Security Groups repetitivos** (`sg_mqtt_broker` y `sg_dashboard_web`) en un **módulo local reutilizable** en `./modules/security_group`.
   - Asegúrate de que todos los recursos incluyan tus iniciales (`ke`) en su nombre o etiqueta `Name`.

---

## ✅ Comandos de Verificación Esperados

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan -var="ambiente=dev"
terraform plan -var="ambiente=prod"
```
