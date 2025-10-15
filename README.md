# Redis Cluster - Parcial 2 Sistemas Distribuidos

Este repo provee los recursos de infraestructura necesarios para el parcial.

Este módulo de Terraform crea un Redis Cluster (Amazon ElastiCache) dentro de la infraestructura del proyecto del parcial pasado.  
Forma parte del grupo de servicios usados por las Lambdas y el flujo general del sistema.

---

## Componentes creados

- VPC: red donde se desplegará el cluster.
- Security Group: reglas para permitir el acceso a Redis.
- ElastiCache Redis Cluster: instancia principal de Redis.
- IAM Role: rol asociado para futuras integraciones con Lambdas u otros servicios.

---

## Archivos principales

`versions.tf` | Define la versión de Terraform y el provider AWS  
 `provider.tf` | Configura la región y etiquetas por defecto  
 `variables.tf` | Contiene las variables del proyecto  
 `vpc.tf` | Crea o referencia la VPC donde estará el Redis  
 `security.tf` | Define el grupo de seguridad y reglas de acceso  
 `elasticache.tf` | Crea el cluster Redis  
 `iam.tf` | Define el rol IAM básico asociado al Redis  
 `outputs.tf` | Exporta los valores del cluster (endpoint, puerto, rol IAM)

---

## Requisitos

- Terraform >= 1.0
- Cuenta AWS con permisos para crear VPC, IAM, ElastiCache, etc.
- (Opcional) AWS CLI y perfil configurado

---

## Despliegue

1. Inicializar Terraform:
   terraform init

2. Validar la configuración:
   terraform validate

3. Ver el plan de recursos:
   terraform plan

4. Aplicar el plan:
   terraform apply
