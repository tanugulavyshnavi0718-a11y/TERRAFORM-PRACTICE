
# VPC Variables

variable "cidr_block" {
  type = string
}

variable "subnet_cidr_block" {
  type = string
}

variable "subnet2_cidr_block" {
  type = string
}

# EC2 Variable

variable "instance_type" {
  type = string
}

# S3 Variable

variable "bucket_name" {
  type = string
}

# RDS Variables

variable "subnet_group_name" {
  type = string
}

variable "db_identifier" {
  type = string
}

variable "instance_class" {
  type = string
}

variable "db_name" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}



# Lambda Variables

variable "lambda_role_name" {
  type = string
}

variable "lambda_function_name" {
  type = string
}
