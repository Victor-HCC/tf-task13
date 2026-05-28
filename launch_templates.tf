# Blue Launch Template
resource "aws_launch_template" "blue" {
  name          = local.blue_template_name
  image_id      = var.ami_id
  instance_type = var.instance_type

  user_data = local.blue_user_data

  vpc_security_group_ids = [
    data.aws_security_group.ssh.id,
    data.aws_security_group.http.id,
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(local.common_tags, {
      Name        = "${var.prefix}-blue-instance"
      Environment = "blue"
    })
  }

  tags = merge(local.common_tags, {
    Name        = local.blue_template_name
    Environment = "blue"
  })
}

# Green Launch Template
resource "aws_launch_template" "green" {
  name          = local.green_template_name
  image_id      = var.ami_id
  instance_type = var.instance_type

  user_data = local.green_user_data

  vpc_security_group_ids = [
    data.aws_security_group.ssh.id,
    data.aws_security_group.http.id,
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(local.common_tags, {
      Name        = "${var.prefix}-green-instance"
      Environment = "green"
    })
  }

  tags = merge(local.common_tags, {
    Name        = local.green_template_name
    Environment = "green"
  })
}
