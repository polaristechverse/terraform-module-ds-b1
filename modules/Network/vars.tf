variable "vpc_cidr_block" {}
variable "vpc_name" {}
variable "Public_Subnet_CIDR" {
     type = list(string)
}
variable "Private_Subnet_CIDR" {
     type = list(string)
}
variable "az" {}
variable "env" {}
variable "NGW_ID" {}