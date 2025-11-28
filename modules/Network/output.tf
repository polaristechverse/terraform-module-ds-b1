output vpc_id{
    value = aws_vpc.modulesvpc.id
}
output vpc_name{
    value = var.vpc_name
}
output "env" {
  value = var.env
}
output "Public_Subnet_id" {
  value = aws_subnet.modulePublicSubnet.*.id
}

output "Public_Subnet_id_1" {
   value = aws_subnet.modulePublicSubnet.0.id
}



output "Private_Subnet_id" {
  value = aws_subnet.modulePrivateSubnet.*.id
}

output "Private_Subnet_id_1" {
   value = aws_subnet.modulePrivateSubnet.0.id
}
