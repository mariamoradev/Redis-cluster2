variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nombre base del proyecto (prefijo de recursos)"
  type        = string
  default     = "financiera_app"
}

variable "env" {
  description = "Ambiente (dev/stage/prod)"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "Región donde se desplegarán los recursos de AWS"
  type        = string
  default     = "us-east-1"
}

variable "owner" {
  description = "Responsable o equipo"
  type        = string
  default     = "devTeam"
}

# Rutas a los ZIP placeholders infra/lambdas)
variable "lambda_zip_register" {
  description = "Ruta ZIP lambda register"
  type        = string
  default     = "lambdas/register.zip"
}

variable "lambda_zip_login" {
  description = "Ruta ZIP lambda login"
  type        = string
  default     = "lambdas/login.zip"
}

variable "lambda_zip_notify" {
  description = "Ruta ZIP lambda notify/generic"
  type        = string
  default     = "lambdas/notify.zip"
}


# Variables adicionales para Redis


variable "redis_node_type" {
  description = "Tipo de instancia para los nodos de Redis"
  type        = string
  default     = "cache.t3.micro"
}

variable "redis_num_cache_clusters" {
  description = "Número de nodos en el clúster Redis"
  type        = number
  default     = 1
}

variable "vpc_cidr" {
  description = "CIDR de la VPC donde se desplegará Redis"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr_a" {
  description = "CIDR de la primera subred"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet_cidr_b" {
  description = "CIDR de la segunda subred"
  type        = string
  default     = "10.0.2.0/24"
}


# Variables locales para etiquetas comunes

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.env
    ManagedBy   = "Terraform"
  }
}
