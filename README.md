# 🚀 AWS EC2 Infrastructure Provisioning with Terraform

Automated deployment of an **AWS EC2 Ubuntu web server** using **Terraform (HCL)**, featuring dynamic configuration variables, custom `user-data` bootstrapping with **Nginx**, and remote state backup in **Amazon S3**.

---

## 🛠️ Tech Stack
* **Infrastructure as Code:** Terraform (`>= 1.5.0`)
* **Cloud Provider:** Amazon Web Services (EC2, VPC, IAM, S3)
* **Operating System:** Ubuntu Linux
* **Web Server:** Nginx (bootstrapped via `user-data.sh`)

---

## 📂 Project Structure

```text
terraform_hcl_demo/
├── main.tf          # Provider, S3 backend, EC2 instance, and output blocks
├── variables.tf     # Input variable declarations (AWS region)
├── user-data.sh     # Boot script to install Nginx and deploy custom dashboard
└── README.md        # Project documentation and setup guide
```

---

## ⚙️ Step 1: Install Terraform on Ubuntu

1. **Update system packages and install prerequisites:**
   ```bash
   sudo apt-get update && sudo apt-get install -y gnupg software-properties-common wget
   ```

2. **Add the official HashiCorp GPG signing key:**
   ```bash
   wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
   ```

3. **Add the official HashiCorp APT repository:**
   ```bash
   echo "deb [arch=\((dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com \)(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
   ```

4. **Install Terraform and verify the version:**
   ```bash
   sudo apt update && sudo apt install -y terraform
   terraform -version
   ```

---

## 🔐 Step 2: Configure AWS Credentials

By default, Terraform detects AWS credentials exported in your terminal environment so you never have to hardcode keys inside your `.tf` files.

```bash
export AWS_ACCESS_KEY_ID="YOUR_ACCESS_KEY_ID"
export AWS_SECRET_ACCESS_KEY="YOUR_SECRET_ACCESS_KEY"
export AWS_DEFAULT_REGION="us-east-1"
```

---

## 📄 Step 3: Core Configuration (`main.tf`)

A standard `main.tf` defines the required Terraform version, cloud provider, S3 remote state backend, and EC2 infrastructure resources.

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "s3-terraform-backup122"
    key          = "dev/ec2-demo/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws-region
}

resource "aws_instance" "web" {
  ami                         = "ami-053ba1bd74519b67b"
  instance_type               = "t3.micro"
  key_name                    = "demo_key_tfm"
  user_data                   = file("user-data.sh")
  user_data_replace_on_change = true

  tags = {
    Name = "Terraform Demo"
  }
}

output "website_url" {
  description = "Live dashboard URL"
  value       = "http://\${aws_instance.web.public_ip}"
}
```

---

## 🚀 Step 4: Terraform Workflow Commands

Run these commands inside your project directory to initialize, validate, deploy, and clean up the infrastructure:

```bash
terraform init      # Initializes providers and connects the S3 backend
terraform fmt       # Formats HCL files cleanly
terraform validate  # Checks syntax and configuration validity
terraform plan      # Previews infrastructure changes before applying
terraform apply     # Provisions the EC2 instance (type 'yes' to confirm)
terraform destroy   # Terminates resources after testing to avoid charges
```

---

## 📸 Deployment Screenshots

### 1. Main.tf
<img width="1077" height="922" alt="main" src="https://github.com/user-attachments/assets/c8b083b9-3b2a-4d37-81d1-8a3ad9d4e95e" />

### 2. Userdata.sh
<img width="817" height="922" alt="userdata" src="https://github.com/user-attachments/assets/7b5efd7c-f1be-438b-970b-fa5f960658c8" />

### 3. Statefile in S3 bucket
<img width="1527" height="417" alt="statefile" src="https://github.com/user-attachments/assets/e4739091-b393-4a8e-b3cd-29eec5475829" />

### 4. `terraform apply` Output
![Terraform Apply](images/terraform-apply.png)

### 5. AWS EC2 Instance Running
![AWS EC2 Console](images/ec2-running.png)

### 6. Live Nginx Status Dashboard
![Live Dashboard](images/live-dashboard.png)

