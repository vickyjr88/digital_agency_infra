# Infrastructure as Code (Terraform)

This directory contains the Terraform configuration to provision the AWS infrastructure required for the Digital Agency application.

## Resources Provisioned
- **EC2 Instance**: t2.micro (Free Tier) with Docker installed.
- **RDS Instance**: db.t3.micro (PostgreSQL) (Free Tier).
- **ECR Repositories**: For storing Backend and Frontend Docker images.
- **Security Groups**: Configuring network access.

## Prerequisites
1. [Install Terraform](https://developer.hashicorp.com/terraform/downloads).
2. [Install AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) and configure it (`aws configure`).
3. Create an EC2 Key Pair in the AWS Console (e.g., `my-key-pair`) and download the `.pem` file.

## Usage

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Plan the deployment:**
   ```bash
   terraform plan -var="db_password=YOUR_SECURE_PASSWORD" -var="key_name=YOUR_KEY_PAIR_NAME"
   ```

3. **Apply the configuration:**
   ```bash
   terraform apply -var="db_password=YOUR_SECURE_PASSWORD" -var="key_name=YOUR_KEY_PAIR_NAME"
   ```

4. **Note the Outputs:**
   After a successful apply, Terraform will output:
   - `ec2_public_ip`: Use this to SSH into your server and for GitHub Secrets.
   - `rds_endpoint`: Use this for your Database Host secret.
   - `ecr_backend_uri`: Use this for your Backend ECR URI secret.
   - `ecr_frontend_uri`: Use this for your Frontend ECR URI secret.

## Destroying Infrastructure
To tear down everything (and stop billing):
```bash
terraform destroy -var="db_password=..." -var="key_name=..."
```
