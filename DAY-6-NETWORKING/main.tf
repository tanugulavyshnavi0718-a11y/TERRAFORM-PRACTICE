resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/16"
tags = {
    Name = "my-vpc-1"
  }
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.name.id
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "my-subnet-public"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.name.id
  cidr_block = "10.0.2.0/24"
  tags = {
    Name = "my-subnet-private"
  }
}

resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name = "my-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.name.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.name.id
  }
  tags = {
    Name = "my-public-route-table"
     }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "name" {
  vpc_id = aws_vpc.name.id
  name = "allow"
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 
  }
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "my-security-group"
  }
}

resource "aws_instance" "name" {
  ami          = "ami-07300d93018670078" 
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.name.id ]
  associate_public_ip_address = true
  tags = {
    Name = "my-ec2-instance"
  }
  
}