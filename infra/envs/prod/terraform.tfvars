aws_region              = "us-east-1"
environment             = "prod"
vpc_cidr                = "10.1.0.0/16"
public_subnets          = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnets         = ["10.1.10.0/24", "10.1.11.0/24"]
db_instance_class       = "db.r6g.large"
backup_retention_period = 30
deletion_protection     = true
