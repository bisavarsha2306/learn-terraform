variable "environment" {
    default = "dev"
}

variable "Project"{
    default = "roboshop"
}

variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "AMI ID of the instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type of EC2"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be one of t3.small, t3.micro, t3.medium or t3.large."
  }
}

variable "instance" {
     type = list
        default = ["mongodb", "redis"] 
        #"mysql", "rabbitmq", "catalogue", "user",  "payment", "frontend"
}

variable "zone_id"{
    default = "Z01595761DU804AX48D64"
}

variable "domain_name"{
    default = "daws92s.store"
}