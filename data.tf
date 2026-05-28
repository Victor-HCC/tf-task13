data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = [var.vpc_id]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "tag:Name"
    values = var.public_subnet_ids
  }
}

data "aws_security_group" "ssh" {
  filter {
    name   = "group-name"
    values = [var.sg_ssh_name]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}

data "aws_security_group" "http" {
  filter {
    name   = "group-name"
    values = [var.sg_http_name]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}

data "aws_security_group" "lb" {
  filter {
    name   = "group-name"
    values = [var.sg_lb_name]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}
