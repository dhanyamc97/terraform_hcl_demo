terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = var.aws-region
}


resource "aws_instance" "web" {
  ami           =  "ami-053ba1bd74519b67b"
  instance_type = "t3.micro"
  
  tags = {
    Name = "Terraform Demo"
  }
}
