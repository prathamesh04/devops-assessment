variable "aws_region" { type = string }

variable "environment" { type = string }

variable "vpc_cidr" { type = string }

variable "public_subnets" { type = list(string) }

variable "private_subnets" { type = list(string) }

variable "db_instance_class" { type = string }

variable "backup_retention_period" { type = number }

variable "deletion_protection" { type = bool }
