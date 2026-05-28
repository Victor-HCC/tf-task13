locals {
  lb_name             = "${var.prefix}-lb"
  blue_tg_name        = "${var.prefix}-blue-tg"
  green_tg_name       = "${var.prefix}-green-tg"
  blue_template_name  = "${var.prefix}-blue-template"
  green_template_name = "${var.prefix}-green-template"
  blue_asg_name       = "${var.prefix}-blue-asg"
  green_asg_name      = "${var.prefix}-green-asg"

  blue_user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1>Blue Environment</h1>" > /var/www/html/index.html
  EOF
  )

  green_user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1>Green Environment</h1>" > /var/www/html/index.html
  EOF
  )

  common_tags = {
    ManagedBy = "Terraform"
    Project   = var.prefix
  }
}
