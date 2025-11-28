module "dev_security" {
  source   = "../modules/Security"
  vpc_id   = module.dev_network.vpc_id
  vpc_name = module.dev_network.vpc_name
  env      = module.dev_network.env
}
