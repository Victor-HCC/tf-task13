variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
}

variable "prefix" {
  description = "Resource name prefix used for all named resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the existing VPC to deploy resources into"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the load balancer and Auto Scaling groups"
  type        = list(string)
}

variable "sg_ssh_name" {
  description = "Name of the existing security group that allows SSH access to EC2 instances"
  type        = string
}

variable "sg_http_name" {
  description = "Name of the existing security group that allows HTTP access to EC2 instances"
  type        = string
}

variable "sg_lb_name" {
  description = "Name of the existing security group that allows HTTP access to the Application Load Balancer"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type used in the Blue and Green launch templates"
  type        = string
}

variable "ami_id" {
  description = "Amazon Machine Image ID used for EC2 instances in both environments"
  type        = string
}

variable "blue_weight" {
  description = "Traffic weight assigned to the Blue target group for weighted routing on the load balancer"
  type        = number
}

variable "green_weight" {
  description = "Traffic weight assigned to the Green target group for weighted routing on the load balancer"
  type        = number
}

variable "asg_min_size" {
  description = "Minimum number of EC2 instances in each Auto Scaling group"
  type        = number
}

variable "asg_max_size" {
  description = "Maximum number of EC2 instances in each Auto Scaling group"
  type        = number
}

variable "asg_desired_capacity" {
  description = "Desired number of EC2 instances in each Auto Scaling group"
  type        = number
}
