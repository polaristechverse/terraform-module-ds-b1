module "dev_network" {
  source              = "../modules/Network"
  vpc_cidr_block      = "10.1.0.0/16"
  vpc_name            = "PolarisDev"
  Public_Subnet_CIDR  = ["10.1.1.0/24", "10.1.2.0/24"]
  Private_Subnet_CIDR = ["10.1.10.0/24", "10.1.20.0/24"]
  az                  = ["ap-south-1a", "ap-south-1b"]
  env                 = "Dev"
  NGW_ID              = null
}
