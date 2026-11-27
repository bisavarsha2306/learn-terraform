terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }
  
  backend "s3" {
  bucket       = "devops-state-92s"
    key        = "devops-state-92s.tfstate"
    region     = "us-east-1"
    encrypt    = true
    use_lockfile = true
  }
}


provider "aws" {
  region = "us-east-1"
}