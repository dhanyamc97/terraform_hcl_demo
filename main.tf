terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  # Stores and backs up terraform.tfstate in Amazon S3
  backend "s3" {
    bucket       = "s3-terraform-backup122" # Replace with your actual S3 bucket name
    key          = "dev/ec2-demo/terraform.tfstate"     # Folder path and filename inside the bucket
    region       = "ap-southeast-2"                          # Region where the S3 bucket lives
    encrypt      = true                                 # Encrypts the state file at rest
    use_lockfile = true                                 # Native S3 state locking (Terraform 1.10+)
  }
}
provider "aws" {
  region = var.aws-region
}


resource "aws_instance" "web" {
  ami           =  "ami-053ba1bd74519b67b"
  instance_type = "t3.micro"
  key_name = "demo_key_tfm"
  user_data     = file("user_data.sh")
  

  tags = {
    Name = "Terraform Demo"
  }
}  
  
  output "website_url" {
  description = "Live dashboard URL for browser screenshot"
  value       = "http://${aws_instance.web.public_ip}"
}

