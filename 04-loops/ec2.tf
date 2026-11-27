resource "aws_instance" "roboshop" {
  #count = 2
  count = length (var.instance)
  instance_type = var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [
     aws_security_group.common.id,
     aws_security_group.roboshop[count.index].id
    ]

  tags = {
    Name = "${var.Project}-${var.environment}-${var.instance[count.index]}"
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
    Name = "roboshop-web"
  }
}

resource "aws_security_group" "roboshop" {
  #count = 2
  count = length(var.instance)
  name         = "${var.Project}-${var.environment}-${var.instance[count.index]}"
  description  = "A common SG for all instance of roboshop"

  ingress {
    from_port            = 0
    to_port              = 0
    protocol             = "-1"
    cidr_blocks          = ["0.0.0.0/0"]
  }

  egress {
    from_port            = 0
    to_port              = 0
    protocol             = "-1"
    cidr_blocks          = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.Project}-${var.environment}-${var.instance[count.index]}"
  }
}