terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}


resource "aws_instance" "my_ec2" {
  ami           = "ami-0956c0e8f810294ef"

  instance_type = "t3.micro"

  key_name = "vyshnaviii-key"

  user_data = file("userdata.sh")

  tags = {
    Name = "Terraform-EC2"
  }
}