# terraform_hcl_demo
Terraform HCL

## Installation
## 1. Update System and Install Prerequisites
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common wget
## 2. Add the HashiCorp GPG Key
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
## 3. Add the Official HashiCorp Repository
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
## 4. Update and Install Terraform
sudo apt update && sudo apt install terraform
## 5. Verify the Installation 
terraform -version


## A standard main.tf file defines your required Terraform providers, configures the target platform, and declares the infrastructure resources you want to build.

# 1. Configure Terraform and required provider plugins
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
# 2. Configure the cloud provider
provider "aws" {
  region = "ap-south-1" # Mumbai region
}

terraform init      # Downloads the required provider plugins
terraform fmt       # Formats your code cleanly
terraform plan      # Previews what Terraform will create or change
terraform apply     # Builds the infrastructure (type 'yes' to confirm)
## insert AWS account
By default, Terraform can detects AWS credentials set in our environment and uses them to sign requests to AWS, That way we dont need to manage credentials in your app. 

% export AWS_ACCESS_KEY_ID="anaccesskey"
% export AWS_SECRET_ACCESS_KEY="asecretkey"
% export AWS_REGION="us-west-2"
% terraform plan
