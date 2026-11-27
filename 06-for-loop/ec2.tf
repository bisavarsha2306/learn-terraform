resource "aws_instance" "roboshop" {
  for_each = var.instance
  instance_type = var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [
     aws_security_group.common.id,
     aws_security_group.roboshop[each.key].id
    ]

  tags = {
    Name = "${var.Project}-${var.environment}-${each.key}"
  }
} 

resource "aws_security_group" "common" {
  name         = "${var.Project}-${var.environment}-common"
  description  = "A common SG for all instances of roboshop"

  egress {
    from_port            = 0
    to_port              = 0
    protocol             = "-1"
    cidr_blocks          = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.Project}-${var.environment}-common"
  }
}

resource "aws_security_group" "roboshop" {
  for_each = var.instance # terraform will give a special variable each
  name         = "${var.Project}-${var.environment}-${each.key}"
  description  = "A common SG for all instance of roboshop"

  ingress {
    from_port            = each.value.port_no
    to_port              = each.value.port_no
    protocol             = "tcp"
    cidr_blocks          = ["0.0.0.0/0"]
  }

  egress {
    from_port            = 0
    to_port              = 0
    protocol             = "-1"
    cidr_blocks          = ["0.0.0.0/0"]
  }

  tags = {
     Name = "${var.Project}-${var.environment}-${each.key}"
  }
}