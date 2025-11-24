variable "aws_region" {
  description = "AWS Region"
  default     = "eu-north-1"
}

variable "db_username" {
  description = "Database master username"
  default     = "postgres"
}

variable "db_password" {
  description = "Database master password"
  sensitive   = true
}

variable "key_name" {
  description = "Name of the SSH key pair to use for EC2"
}
