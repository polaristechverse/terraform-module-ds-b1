resource "aws_lb_target_group" "demomodule_TargetGroup" {
  name     = var.tgname
  port     = 80
  protocol = "TCP"
  vpc_id   = var.vpc_id
}

resource "aws_lb_target_group_attachment" "demomodule_TargetGroup_ec2" {
  count            = var.env == "Prod" ? 2 : 2
  target_group_arn = aws_lb_target_group.demomodule_TargetGroup.arn
  target_id        = var.env == "Prod" ? element(var.PrivateServers, count.index) : element(var.PublicServers, count.index)
  port             = 80
}

resource "aws_lb" "test" {
  name               = var.nlbname
  internal           = false
  load_balancer_type = "network"
  subnets            = var.Public_subnets
  security_groups    = [var.sg_id]

  enable_deletion_protection = false
  tags = {
    env = var.env
  }
}
