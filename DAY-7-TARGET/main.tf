resource "aws_vpc" "name" {
cidr_block = "10.0.0.0/16"
tags = {
    Name = "my-vpc-1"
  }
}

# resource "s3_bucket" "my_bucket" {
#   bucket = "my-bucketttt-terraformmmmm-123456"
#   tags = {
#     Name = "My bucket"
# }
# }

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.name.id
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "my-subnet-public"
} 
}

# target commands
# 1 terraform plan -target=aws_vpc.name
# 2) terraform apply -target=aws_vpc.name
# 3)terraform destroy -target=aws_vpc.name
# 4)terraform apply -auto-approve -target=aws_vpc.name 
# 4)terraform destroy -target=aws_vpc.name -auto-approve
