aws_region = "eu-west-1"
prefix     = "cmtr-a7qm9ixv"

vpc_id            = "cmtr-a7qm9ixv-vpc"
public_subnet_ids = ["cmtr-a7qm9ixv-public-subnet1", "cmtr-a7qm9ixv-public-subnet2"]

sg_ssh_name  = "cmtr-a7qm9ixv-sg-ssh"
sg_http_name = "cmtr-a7qm9ixv-sg-http"
sg_lb_name   = "cmtr-a7qm9ixv-sg-lb"

instance_type = "t3.micro"
ami_id        = "ami-0e59c64f4e013cb5f"

blue_weight  = 100
green_weight = 0

asg_min_size         = 1
asg_max_size         = 2
asg_desired_capacity = 1
