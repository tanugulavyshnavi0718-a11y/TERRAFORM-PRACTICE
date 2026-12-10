resource "aws_instance" "name" {
  instance_type = "t3.micro"
  ami   =  "ami-052592480e545694f"
  depends_on = [aws_s3_bucket.bucket] # dependency on S3 bucket creation
  tags = {
    Name = "my-instance"
  }
}

resource "aws_s3_bucket" "bucket" {
  bucket = "my-unique-bucket-name-123456666667890"

}