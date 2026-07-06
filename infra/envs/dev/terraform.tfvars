aws_region              = "us-east-1"
environment             = "dev"
vpc_cidr                = "10.0.0.0/16"
public_subnets          = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets         = ["10.0.10.0/24", "10.0.11.0/24"]
db_instance_class       = "db.t4g.micro"
backup_retention_period = 1
deletion_protection     = false
