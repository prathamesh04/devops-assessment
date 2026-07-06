variable "vpc_id" { type = string }
variable "environment" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "ecs_sg_id" { type = string }
variable "db_instance_class" { type = string }
variable "backup_retention_period" { type = number }
variable "deletion_protection" { type = bool }

resource "aws_security_group" "rds" {
  name        = "${var.environment}-rds-sg"
  vpc_id      = var.vpc_id
  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.ecs_sg_id] # Strictly limits traffic to ECS only
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_subnet_group" "main" {
  name       = "${var.environment}-db-subnet-group"
  subnet_ids = var.private_subnet_ids
}

resource "aws_db_instance" "postgres" {
  identifier              = "${var.environment}-postgres"
  allocated_storage       = 20
  engine                  = "postgres"
  engine_version          = "15.4"
  instance_class          = var.db_instance_class
  username                = "dbadmin"
  password                = "SuperSecretPasswordChangingLater123!"
  db_subnet_group_name    = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  skip_final_snapshot     = var.environment == "dev" ? true : false
  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection
}
