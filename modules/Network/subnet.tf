resource "aws_subnet" "modulePublicSubnet" {
  count  = length(var.Public_Subnet_CIDR)
  vpc_id = aws_vpc.modulesvpc.id
  cidr_block = element(var.Public_Subnet_CIDR,count.index)
  availability_zone = element(var.az,count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }

}
resource "aws_subnet" "modulePrivateSubnet" {
  count  = length(var.Private_Subnet_CIDR)
  vpc_id = aws_vpc.modulesvpc.id
  cidr_block = element(var.Private_Subnet_CIDR,count.index)
  availability_zone = element(var.az,count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }

}
