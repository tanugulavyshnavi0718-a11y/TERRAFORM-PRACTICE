
# # Primary RDS Database

# resource "aws_db_instance" "default" {
#   allocated_storage      = 10
#   db_name                = "mydb"
#   identifier             = "rds-test"
#   engine                 = "mysql"
#   engine_version         = "8.0"
#   instance_class         = "db.t3.micro"
#   username               = "admin"
#   password               = "Cloud123"
#   db_subnet_group_name   = data.aws_db_subnet_group.subgrpp.name
#   parameter_group_name   = "default.mysql8.0"
#   backup_retention_period = 1

#   tags = {
#     Name = "mydb"
#   }

 
# }

# data "aws_db_subnet_group" "subgrpp" {
# name = "subgrpp"

# }

# # # RDS Read Replica

# resource "aws_db_instance" "read_replica" {
#   identifier = "rds-read-replica"

#   replicate_source_db = aws_db_instance.default.identifier

#   instance_class = "db.t3.micro"

#   publicly_accessible = false


# }




# # # Snapshot from Read Replica only

# resource "aws_db_snapshot" "replica_snapshot" {
#   db_instance_identifier = aws_db_instance.read_replica.identifier

#   db_snapshot_identifier = "read-replica-snapshot"
# }


# resource "aws_db_instance" "new_db" {
#   identifier          = "new-db"
#   snapshot_identifier =  "read-replica-snapshot"

#   instance_class = "db.t3.micro"

#   publicly_accessible = false

  
# }