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
  

  tags = {
    Name = "Terraform Demo"
  }
  
   #  Connection block tells Terraform how to SSH into the new server
  connection {
    type        = "ssh"
    user        = "ubuntu" # Use "ec2-user" if using Amazon Linux
    private_key = file("demo_key_tfm.pem")
    host        = self.public_ip
  }
  
   #  Remote-exec provisioner runs terminal commands on the EC2 instance
  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update -y",
      "sudo apt-get install -y nginx",
      "sudo systemctl start nginx"
    ]
  }
}
