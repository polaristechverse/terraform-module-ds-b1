resource "aws_vpc" "modulesvpc" {
  cidr_block = var.vpc_cidr_block
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
    Env=var.env
  }
}

resource "aws_internet_gateway" "moduleIGW" {
  vpc_id = aws_vpc.modulesvpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}