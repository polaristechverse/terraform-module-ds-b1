output "PublicEc2_id" {
  value = aws_instance.demomodulec2.*.id
}

output "PrivateEc2_id" {
  value = aws_instance.demomodulec2Private.*.id
}