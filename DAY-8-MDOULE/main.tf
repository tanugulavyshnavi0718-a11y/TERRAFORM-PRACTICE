resource "aws_vpc" "name" {
  cidr_block =var.cidr_block 
  tags = {
    Name = "my-vpc"
  }
}

resource "aws_subnet" "name" {
  vpc_id     = aws_vpc.name.id
  cidr_block = var.subnet_cidr_block
  tags = {
    Name = "my-subnet"
  }
}

resource "aws_instance" "name" {
  ami           = "ami-0447ae07d2969fb2e"
  instance_type = var.instance_type
  subnet_id     = aws_subnet.name.id
  tags = {
    Name = "my-instance"
  }
}
