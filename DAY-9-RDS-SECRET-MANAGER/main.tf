resource "aws_db_instance" "default" {
  allocated_storage    = 10
  storage_type         = "gp2"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name                 = "mydb"
  username             = "admin"
manage_master_user_password = true # This line is added to manage the master user password through AWS Secrets Manager
  parameter_group_name = "default.mysql8.0"
  db_subnet_group_name = aws_db_subnet_group.subgrp.id
  skip_final_snapshot   = true

  tags = {
    Name = "my-db-instance"
  }
  
}

# data "aws_subnet" "sub-1" {
#   filter {
#     name   = "tag:Name"
#     values = ["sub-1"]
#   }
# }

# data "aws_subnet" "sub-2" {
#   filter {
#     name   = "tag:Name"
#     values = ["sub-2"]
#   }
# }

# resource "aws_db_subnet_group" "subgrp" {
#   name       = "my-db-subnet-group"
#   subnet_ids = [data.aws_subnet.sub-1.id, data.aws_subnet.sub-2.id]

#   tags = {
#     Name = "my-db-subnet-group"
#   }
# }