variable "bucket_name" {
  description = "Nom du bucket S3"
  type        = string
  default     = "mon-bucket-securise-2025-terraform"
}

variable "environment" {
  description = "Environnement de déploiement"
  type        = string
  default     = "dev"
}

variable "enable_versioning" {
  description = "Activer le versioning des objets"
  type        = bool
  default     = true
}