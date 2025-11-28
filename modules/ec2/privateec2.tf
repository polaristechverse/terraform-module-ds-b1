resource "aws_instance" "demomodulec2Private" {
  count                  = var.env == "Dev" ? 0 : 2
  ami                    = lookup(var.ami, var.region)
  instance_type          = var.instance_type
  key_name               = lookup(var.key_name, var.region)
  subnet_id              = element(var.private_subnet_id, count.index)
  vpc_security_group_ids = [var.sg_id]
  tags = {
    "Name" = "${var.vpc_name}-Web-Server-${count.index + 1}"
    "Env"  = var.env
  }
  associate_public_ip_address = true
  user_data                   = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
echo "*************************************************************" 
echo "<h1><center>Web-Server</center></h1>" >> /var/www/html/index.nginx-debian.html
echo "<h1><center>${var.vpc_name}-webserver-${count.index + 1}</center></h1>" >> /var/www/html/index.nginx-debian.html
EOF
}
