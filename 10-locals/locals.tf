locals {
    instance_type = "t3.micro"
    name = "${var.Project}-${var.environment}"
    common_tags = {
        Projects = var.Project
        environment = var.environment
        Terraform = "true"
    }
    ec2_tags = merge(
      local.common_tags,
      {
        name = "${local.name}-local-demo"
      }
    )
}