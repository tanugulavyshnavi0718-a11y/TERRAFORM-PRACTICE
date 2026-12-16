
# VPC

resource "aws_vpc" "name" {
  cidr_block = var.cidr_block

  tags = {
    Name = "my-vpc"
  }
}

# Subnet 1

resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.name.id
  cidr_block        = var.subnet_cidr_block
  availability_zone = "ap-southeast-2a"

  tags = {
    Name = "my-subnet-1"
  }
}

# Subnet 2

resource "aws_subnet" "subnet2" {
  vpc_id            = aws_vpc.name.id
  cidr_block        = var.subnet2_cidr_block
  availability_zone = "ap-southeast-2b"

  tags = {
    Name = "my-subnet-2"
  }
}

# EC2 Instance

resource "aws_instance" "name" {
  ami           = "ami-038d9ed45b4acbc36"
  instance_type = var.instance_type
  subnet_id     = aws_subnet.subnet1.id

  tags = {
    Name = "my-instance"
  }
}

# S3 Bucket

resource "aws_s3_bucket" "name" {
  bucket = var.bucket_name

  tags = {
    Name = var.bucket_name
  }
}

# RDS Subnet Group

resource "aws_db_subnet_group" "rds_subnet" {
  name = var.subnet_group_name

  subnet_ids = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet2.id
  ]

  tags = {
    Name = var.subnet_group_name
  }
}

# RDS Instance

resource "aws_db_instance" "my_rds" {
  identifier = var.db_identifier

  engine         = "mysql"
  engine_version = "8.0"
  instance_class = var.instance_class

  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.rds_subnet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  skip_final_snapshot = true
  deletion_protection = false
}


resource "aws_security_group" "rds_sg" {
  name        = "terraform-rds-sg"
  description = "Allow MySQL access"
  vpc_id      = aws_vpc.name.id

  ingress {
    description = "MySQL access"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Lambda ZIP File

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

# IAM Role

resource "aws_iam_role" "lambda_role" {
  name = var.lambda_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"

      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

# IAM Policy Attachment

resource "aws_iam_role_policy_attachment" "lambda_policy" {
  role = aws_iam_role.lambda_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Lambda Function

resource "aws_lambda_function" "my_lambda" {
  function_name = var.lambda_function_name

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  role    = aws_iam_role.lambda_role.arn
  handler = "lambda_function.lambda_handler"
  runtime = "python3.12"

  timeout     = 10
  memory_size = 128
}
