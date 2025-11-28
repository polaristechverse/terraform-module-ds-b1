module "prod_security" {
  source   = "../modules/Security"
  vpc_id   = module.prod_network.vpc_id
  vpc_name = module.prod_network.vpc_name
  env      = module.prod_network.env
}