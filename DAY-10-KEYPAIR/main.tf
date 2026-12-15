provider "aws" {
  region = "ap-southeast-2"
}

# Create Key Pair
resource "aws_key_pair" "my_keyy" {
  key_name   = "vyshnaviii-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

# using key pair creating instance
resource "aws_instance" "name" {
  ami = "ami-0956c0e8f810294ef"
  instance_type = "t3.micro"
  key_name = aws_key_pair.my_keyy.key_name
  
}