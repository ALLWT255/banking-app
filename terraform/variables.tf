variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnets" {
  description = "Map of Availability Zones to public subnet CIDRs"
  type        = map(string)
}

variable "private_subnets" {
  description = "Map of Availability Zones to private subnet CIDRs"
  type        = map(string)
}
variable "db_name" {
  description = "Name of the PostgreSQL database"
  type        = string
}

variable "enable_dev_http_listener" {
  description = "Enable the temporary HTTP listener for development only; keep disabled in staging and production"
  type        = bool
  default     = false
}
variable "enable_database" {
  description = "Whether to deploy the RDS PostgreSQL database"
  type        = bool
  default     = false
}
variable "jwt_secret_arn" {
  description = "ARN of the JWT signing key stored in AWS Secrets Manager"
  type        = string
  default     = null
}

variable "backend_image_digest" {
  description = "Optional SHA-256 digest for the backend image; unset uses the dev tag"
  type        = string
  default     = null

  validation {
    condition     = var.backend_image_digest == null || can(regex("^sha256:[0-9a-f]{64}$", var.backend_image_digest))
    error_message = "backend_image_digest must be null or a sha256 digest with 64 lowercase hexadecimal characters."
  }
}

variable "alert_email" {
  description = "Email address that receives banking infrastructure alerts"
  type        = string
  sensitive   = true
}