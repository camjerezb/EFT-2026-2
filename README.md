# Evaluación Final Transversal (EFT) — AUY1103 Infraestructura como Código I

Repositorio oficial de casos prácticos para la **Evaluación Final Transversal (40%)** de la asignatura **AUY1103 — Infraestructura como Código I (Duoc UC)**.

Cada estudiante tiene asignado un **proyecto ficticio** en una carpeta independiente. Los proyectos se entregan en un **estado inicial incompleto y con errores intencionales** para que cada estudiante los diagnostique, complete, modularice y mejore según los requerimientos de la pauta oficial (`EFT225_AUY1103_Estudiante.pdf`).

---

## 📋 Asignación de Casos por Estudiante

| # | Estudiante | Iniciales | Proyecto Ficticio | Carpeta del Caso | Región Base | Módulo Público Sugerido |
|---|---|---|---|---|---|---|
| 1 | **Carolina Borquez** | `cb` | FinPay Core (Pagos digitales) | [`caso_01_finpay_core`](./caso_01_finpay_core/) | `us-east-1` | `terraform-aws-modules/s3-bucket/aws` |
| 2 | **Catalina Martinez** | `cm` | MediCloud HIS (Telemedicina) | [`caso_02_medicloud_his`](./caso_02_medicloud_his/) | `us-west-2` | `terraform-aws-modules/security-group/aws` |
| 3 | **Gary Inostroza** | `gi` | RutaSur Logística (Flotas) | [`caso_03_rutasur_logistica`](./caso_03_rutasur_logistica/) | `us-east-1` | `terraform-aws-modules/vpc/aws` |
| 4 | **Juan Carvajal** | `jc` | AulaActiva LMS (Educación) | [`caso_04_aulaactiva_lms`](./caso_04_aulaactiva_lms/) | `us-east-2` | `terraform-aws-modules/s3-bucket/aws` |
| 5 | **Katherinne Espina** | `ke` | AgroData IoT (Sensores) | [`caso_05_agrodata_iot`](./caso_05_agrodata_iot/) | `us-west-2` | `terraform-aws-modules/ec2-instance/aws` |
| 6 | **Marcelo Plaza** | `mp` | CineAndes Stream (Streaming) | [`caso_06_cineandes_stream`](./caso_06_cineandes_stream/) | `us-east-1` | `terraform-aws-modules/vpc/aws` |
| 7 | **Marcos Pino** | `mpi` | VoltGrid Energía (Telemetría) | [`caso_07_voltgrid_energia`](./caso_07_voltgrid_energia/) | `us-east-2` | `terraform-aws-modules/security-group/aws` |
| 8 | **Mario Guaquiante** | `mg` | MercaVerde Eco (E-commerce) | [`caso_08_mercaverde_eco`](./caso_08_mercaverde_eco/) | `us-west-2` | `terraform-aws-modules/s3-bucket/aws` |

---

## 🛠️ Instrucciones Generales para el Estudiante

1. **Clonar el repositorio** y trabajar únicamente dentro de la carpeta asignada a tu nombre.
2. **Revisar el `README.md` interno** de tu carpeta para conocer el contexto del negocio, los errores a depurar y los `TODO` a completar.
3. **Configurar tus credenciales de AWS** mediante variables de entorno (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` si usas AWS Academy).
4. **Completar el Ítem I (Ejecución y Depuración):**
   - Corregir los errores de código para que `terraform fmt -check`, `terraform validate` y `terraform plan` funcionen sin errores.
   - Configurar y activar el **backend remoto (S3)** en `backend.tf` (y demostrar gestión/corrección de discrepancias de estado).
   - Completar los **Data Sources** (`data.tf`) y recursos faltantes.
   - Integrar el **módulo del registro público** de Terraform indicado.
5. **Completar el Ítem II (Mejoras y Refactorización):**
   - Aplicar **al menos dos funciones internas** de Terraform (`lower()`, `format()`, `join()`, `merge()`, `lookup()`, `cidrsubnet()`, `element()`, etc.) y **expresiones condicionales** (`ambiente == "prod" ? ... : ...`, feature flags).
   - Parametrizar tamaños de instancia, regiones o políticas de seguridad.
   - Refactorizar los **Security Groups repetitivos** en un módulo local reutilizable (`./modules/security_group`).
   - Incluir tus **iniciales** en los nombres/etiquetas de los recursos desplegados.
