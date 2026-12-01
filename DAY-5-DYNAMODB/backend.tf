terraform {
  backend "s3" {
    bucket = "vyhsndsnjnnnhjkkjkjjn"
    key    = "terraform.tfstate"
    use_lockfile = true 
    region = "ap-southeast-2"
  }
}
