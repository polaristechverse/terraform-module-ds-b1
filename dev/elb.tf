module "dev_elb" {
  source         = "../modules/elb"
  tgname         = "Dev-TG"
  vpc_id         = module.dev_network.vpc_id
  env            = module.dev_network.env
  PrivateServers = null
  PublicServers  = module.dev_instance.PublicEc2_id
  nlbname        = "devnlb"
  Public_subnets = module.dev_network.Public_Subnet_id
  sg_id          = module.dev_security.sg_id
}
