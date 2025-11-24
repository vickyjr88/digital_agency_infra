# Terraform Apply Fixes - 2025-11-24

## Issues Encountered

### 1. EC2 Instance Type Error
**Error**: `The specified instance type is not eligible for Free Tier`

**Root Cause**: Using `t2.micro` in `eu-north-1` region (Stockholm), which doesn't support t2 instances.

**Fix Applied**: Changed instance type to `t3.micro` in `compute.tf`
- ✅ `t3.micro` is Free Tier eligible in eu-north-1
- ✅ Provides 750 hours/month under Free Tier

### 2. RDS Permission Error
**Error**: `User: arn:aws:iam::767398109480:user/terraform-deploy is not authorized to perform: rds:CreateDBInstance`

**Root Cause**: IAM user `terraform-deploy` lacks RDS permissions.

**Fix Required**: Attach policies to IAM user via AWS Console

#### Steps to Fix (Choose One):

**Option A: Attach AWS Managed Policies (Recommended)**
1. Go to: https://console.aws.amazon.com/iam/
2. Navigate to: Users → terraform-deploy → Permissions
3. Click: "Add permissions" → "Attach policies directly"
4. Attach these policies:
   - `AmazonEC2FullAccess`
   - `AmazonRDSFullAccess`
   - `AmazonEC2ContainerRegistryFullAccess`
   - `AmazonVPCFullAccess`
5. Click: "Add permissions"

**Option B: Use Custom Policy**
1. Create policy with content from `terraform-policy.json`
2. Attach to `terraform-deploy` user

## After Applying Fixes

Run Terraform again:
```bash
cd infrastructure
terraform apply -var="db_password=YOUR_SECURE_PASSWORD" -var="key_name=agency-key"
```

## Verification Commands

Check instance types available in your region:
```bash
aws ec2 describe-instance-types \
  --filters "Name=free-tier-eligible,Values=true" \
  --region eu-north-1 \
  --query "InstanceTypes[].InstanceType" \
  --output table
```

Verify IAM user permissions (after fixing):
```bash
aws iam list-attached-user-policies --user-name terraform-deploy
```
