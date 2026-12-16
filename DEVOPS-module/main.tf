# vpc
resource "aws_vpc" "name" {
  cidr_block = var.vpc_cidr

tags = {
    name = "my-vpc"
}
}
resource "aws_subnet" "subnet-1" {
    vpc_id = aws_vpc.name.id
    cidr_block = var.subnet1_cidr
    availability_zone = var.availability_zone

    tags = {
      name = "sub-1"
    }
}

resource "aws_subnet" "subnet-2" {
    vpc_id = aws_vpc.name.id
    cidr_block = var.subnet2_cidr
    availability_zone = var.availability_zone

    tags = {
      name = "sub-2"
    }
}



resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id

  tags = {
    name = "igw"
  }
}

resource "aws_route_table" "name" {
  vpc_id = aws_vpc.name.id
  
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.name.id
  }
  tags = {
    name = "rt"
  }
}

resource "aws_route_table_association" "name" {
    subnet_id = aws_subnet.subnet-1.id
    route_table_id = aws_route_table.name.id
}

resource "aws_route_table_association" "name2" {
  subnet_id      = aws_subnet.subnet-2.id
  route_table_id = aws_route_table.name.id
}

resource "aws_security_group" "name" {
  vpc_id = aws_vpc.name.id


   ingress {
    from_port   = 22
    to_port     = 22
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
    Name = "devops-sg"
  }
}

