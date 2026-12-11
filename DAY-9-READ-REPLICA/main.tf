
# Primary RDS Database

resource "aws_db_instance" "default" {
  allocated_storage      = 10
  db_name                = "mydb"
  identifier             = "rds-test"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = "Cloud123"
  db_subnet_group_name   = data.aws_db_subnet_group.subgrpp.name
  parameter_group_name   = "default.mysql8.0"
  backup_retention_period = 1

  tags = {
    Name = "mydb"
  }

 
}

data "aws_db_subnet_group" "subgrpp" {
name = "subgrpp"

}

# RDS Read Replica

resource "aws_db_instance" "read_replica" {
  identifier = "rds-read-replica"

  replicate_source_db = aws_db_instance.default.identifier

  instance_class = "db.t3.micro"

  publicly_accessible = false

#   skip_final_snapshot = true
}
