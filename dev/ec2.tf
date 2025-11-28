module "dev_instance" {
  source = "../modules/ec2"
  ami = {
    "ap-south-1" = "ami-087d1c9a513324697"
    "us-east-1"  = "ami-0c398cb65a93047f2"
  }
  env           = module.dev_network.env
  region        = var.region
  instance_type = "t2.micro"
  key_name = {
    "ap-south-1" = "Default-Laptop_key"
    "us-east-1"  = "DEFAULT_LAPTOP_KEY"
  }
  subnet_id = module.dev_network.Public_Subnet_id
  sg_id     = module.dev_security.sg_id
  vpc_name  = module.dev_network.vpc_name
  private_subnet_id= module.dev_network.Private_Subnet_id
}
