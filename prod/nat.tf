module "prod_nat" {
  source          = "../modules/Nat"
  env             = module.prod_network.env
  vpc_name        = module.prod_network.vpc_name
  Public_Subnet_1 = module.prod_network.Public_Subnet_id_1
}
