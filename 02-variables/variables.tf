
    type = number
    #default = 0
   variable "ami_id" {
  type        = string
  #default     = "ami-0055977a6e828a4f4"
  description = "AMI ID of the instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type of ec2"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be one of t3.small, t3.micro, t3.medium or t3.large."
  }
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-mongodb"
        Enviroment = "dev"
        Terrform = "true"
        Project = "roboshop"
        component = "mongodb"
    }
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
} 

variable "from_port" 