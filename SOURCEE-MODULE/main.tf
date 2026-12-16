
module "aws_resources" {
  source = "../DAY-8-MODULE"

  # VPC
  cidr_block         = var.cidr_block
  subnet_cidr_block  = var.subnet_cidr_block
  subnet2_cidr_block = var.subnet2_cidr_block

  # EC2
  instance_type = var.instance_type

  # S3
  bucket_name = var.bucket_name

  # RDS
  subnet_group_name  = var.subnet_group_name
  db_identifier      = var.db_identifier
  instance_class     = var.instance_class
  db_name            = var.db_name
  db_username        = var.db_username
  db_password        = var.db_password
  

  # Lambda
  lambda_role_name     = var.lambda_role_name
  lambda_function_name = var.lambda_function_name
}

