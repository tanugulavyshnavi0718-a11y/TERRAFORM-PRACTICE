resource "aws_vpc" "main" {
  # count = 0- if you want to create a new VPC, uncomment this line and set count to 1
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "vpc"
  }
}



resource "aws_instance" "main" {
  ami           = "ami-07300d93018670078"
  instance_type = "t3.micro"
  tags = {
    Name = "serverr"
  }
}