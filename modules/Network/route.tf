resource "aws_route_table" "modulePublicRoute" {
  vpc_id = aws_vpc.modulesvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRoute"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.moduleIGW.id
  }
}

resource "aws_route_table_association" "modulePublicRouteassociation" {
  count = length(var.Public_Subnet_CIDR)
  route_table_id = aws_route_table.modulePublicRoute.id
  subnet_id = element(aws_subnet.modulePublicSubnet.*.id,count.index)
}

resource "aws_route_table" "modulePrivateRoute" {
  vpc_id = aws_vpc.modulesvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRoute"
  }
}
resource "aws_route" "nat_route" {
  count                  = var.env == "Prod" ? 1 : 0
  route_table_id         = aws_route_table.modulePrivateRoute.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.NGW_ID
}

resource "aws_route_table_association" "modulePrivateRouteassociation" {
  count = length(var.Public_Subnet_CIDR)
  route_table_id = aws_route_table.modulePrivateRoute.id
  subnet_id = element(aws_subnet.modulePrivateSubnet.*.id,count.index)
}