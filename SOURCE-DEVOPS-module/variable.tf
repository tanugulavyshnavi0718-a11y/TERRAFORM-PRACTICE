
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "subnet1_cidr" {
  description = "CIDR block for subnet 1"
  type        = string
}

variable "subnet2_cidr" {
  description = "CIDR block for subnet 2"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
}
