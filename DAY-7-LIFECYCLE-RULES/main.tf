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


# # # lifecycle rules -2

resource aws_vpc "name" {
  cidr_block = "10.0.0.0/24"
lifecycle {
    create_before_destroy = true

    ignore_changes = [tags]
}
  tags = {  
    Name = "my-vpc-1"
  }
}

# # # lifecycle rules - 2

resource aws_vpc "name" {
  cidr_block = "10.0.0.0/24"

lifecycle {

    prevent_destroy = true  

    ignore_changes = [tags]
}
  tags = {  
    Name = "my-vpc-1"
  }
}

 # # # lifecycle rules - 3

resource aws_vpc "name" {
  cidr_block = "10.0.0.0/24"

lifecycle {
    create_before_destroy = true  

    prevent_destroy = true

    ignore_changes = [tags]
}
  tags = {  
    Name = "my-vpc-1"
  }
}
