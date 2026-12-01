resource aws_vpc "name" {
  cidr_block = "10.0.0.0/24"
  tags = {  
    Name = "my-vpc-1"
  }
}


# lifecycle {
#     create_before_destroy = true
#   }

# lifecycle {
#     prevent_destroy = true
#   }

# lifecycle {
#     ignore_changes = [tags]
#   }