
module "devops" {
  source = "../DEVOPS"

  vpc_cidr          = var.vpc_cidr
  subnet1_cidr      = var.subnet1_cidr
  subnet2_cidr      = var.subnet2_cidr
  availability_zone = var.availability_zone
}
