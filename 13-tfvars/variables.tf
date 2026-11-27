variable "instance_type" {
  type        =  string
  
}

variable "Enviroment" {
    type = string
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-tfvars-demo"
        Enviroment = "dev"
        Terrform = "true"
        Project = "roboshop"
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