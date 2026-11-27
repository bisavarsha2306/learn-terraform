variable "ami_id" {
    type     = string
    default  = "ami-0055977a6e828a4f4"
    description = "ami id of the instance"
}
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type of ec2"
}

variable "Project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "ec2_tags" {
  default = {
    name = "roboshop-dev"
  }
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
} 

variable "from_port"{
    type = number
    default = 0 
}