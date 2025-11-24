# AWS Setup Guide for Digital Agency Deployment

## Step 1: Create an AWS Account
If you don't have one already:
1. Go to https://aws.amazon.com/
2. Click "Create an AWS Account"
3. Follow the signup process (requires credit card, but we'll use Free Tier)

## Step 2: Create an IAM User for Terraform

**Why?** Never use your root account credentials. Create a dedicated user for deployments.

### 2.1 Access IAM Console
1. Log in to AWS Console: https://console.aws.amazon.com/
2. Search for "IAM" in the top search bar
3. Click on "IAM" (Identity and Access Management)

### 2.2 Create User
1. Click **Users** in the left sidebar
2. Click **Create user**
3. **User name**: `terraform-deploy`
4. Click **Next**

### 2.3 Set Permissions
1. Select **Attach policies directly**
2. Search and check these policies:
   - `AmazonEC2FullAccess`
   - `AmazonRDSFullAccess`
   - `AmazonEC2ContainerRegistryFullAccess`
   - `AmazonVPCFullAccess`
3. Click **Next**
4. Click **Create user**

### 2.4 Create Access Keys
1. Click on the user you just created (`terraform-deploy`)
2. Go to **Security credentials** tab
3. Scroll down to **Access keys**
4. Click **Create access key**
5. Select **Command Line Interface (CLI)**
6. Check the confirmation box
7. Click **Next**
8. (Optional) Add description: "Terraform deployment"
9. Click **Create access key**
10. **IMPORTANT**: Copy both:
    - **Access key ID** (e.g., `AKIAIOSFODNN7EXAMPLE`)
    - **Secret access key** (e.g., `wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY`)
    - You can also download the CSV file

## Step 3: Install AWS CLI

### macOS:
```bash
curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
sudo installer -pkg AWSCLIV2.pkg -target /
```

### Verify Installation:
```bash
aws --version
```
Should show something like: `aws-cli/2.x.x Python/3.x.x Darwin/...`

## Step 4: Configure AWS CLI

Run this command:
```bash
aws configure
```

You'll be prompted for 4 values:

1. **AWS Access Key ID**: Paste the Access Key ID from Step 2.4
2. **AWS Secret Access Key**: Paste the Secret Access Key from Step 2.4
3. **Default region name**: Type `eu-north-1` (Stockholm)
4. **Default output format**: Type `json` (or just press Enter)

### Example:
```
AWS Access Key ID [None]: AKIAIOSFODNN7EXAMPLE
AWS Secret Access Key [None]: wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
Default region name [None]: eu-north-1
Default output format [None]: json
```

## Step 5: Verify Configuration

Test that it works:
```bash
aws sts get-caller-identity
```

Should return something like:
```json
{
    "UserId": "AIDAI...",
    "Account": "123456789012",
    "Arn": "arn:aws:iam::123456789012:user/terraform-deploy"
}
```

## Step 6: Create SSH Key Pair

Now create the key pair in the correct region:

```bash
aws ec2 create-key-pair \
  --key-name agency-key \
  --region eu-north-1 \
  --query 'KeyMaterial' \
  --output text > infrastructure/agency-key.pem
```

Set correct permissions:
```bash
chmod 400 infrastructure/agency-key.pem
```

## Step 7: Fix PostgreSQL Version

Check available versions:
```bash
aws rds describe-db-engine-versions \
  --engine postgres \
  --query "DBEngineVersions[?contains(EngineVersion, '16')].EngineVersion" \
  --region eu-north-1 \
  --output table
```

Pick the latest version from the output (e.g., `16.1` or `16.2`).

## You're Ready!

Now you can run:
```bash
cd infrastructure
terraform init
terraform apply -var="db_password=YOUR_SECURE_PASSWORD" -var="key_name=agency-key"
```

---

## Troubleshooting

### "Unable to locate credentials"
- Run `aws configure` again
- Make sure you entered the keys correctly

### "Access Denied"
- Check that your IAM user has the required policies
- Verify with: `aws iam list-attached-user-policies --user-name terraform-deploy`

### "Key pair does not exist"
- Make sure you created the key in the same region: `eu-north-1`
- List keys: `aws ec2 describe-key-pairs --region eu-north-1`
