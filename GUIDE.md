# How to Get Your Credentials for Terraform

To run the Terraform script, you need two pieces of information:
1. **DB Password**: A password you create yourself.
2. **SSH Key Name**: The name of a key pair you create in AWS.

---

## 1. Database Password (`db_password`)
This is **not** something you get from AWS. This is a password **you invent** right now to secure your new database.

*   **Rule**: Make it strong (at least 8 characters, mix of letters/numbers).
*   **Example**: `MySuperSecretPass123!`
*   **Usage**: You will pass this string to Terraform, and Terraform will tell AWS to set this as the password for your new database.

---

## 2. SSH Key Name (`key_name`)
This allows you to log in to your server (EC2 instance) later. You need to create this in the AWS Console first.

### Steps to Create:
1.  Log in to the **[AWS Console](https://console.aws.amazon.com/ec2/)**.
2.  Ensure you are in the correct region (e.g., **eu-north-1** / Stockholm) - check the top right corner.
3.  Go to **EC2 Dashboard**.
4.  In the left sidebar, under **Network & Security**, click **Key Pairs**.
5.  Click the orange **Create key pair** button.
6.  **Name**: Enter a name (e.g., `agency-key`).
7.  **Key pair type**: RSA.
8.  **Private key file format**: `.pem` (for Mac/Linux) or `.ppk` (for Windows/PuTTY).
9.  Click **Create key pair**.
10. **Download**: The file (`agency-key.pem`) will automatically download. **Keep this safe!** You cannot download it again.

### What to use in Terraform:
*   **Value**: The name you typed in step 6 (e.g., `agency-key`).

---

## 3. Running Terraform
Now you have both values. Run the command like this:

```bash
terraform apply -var="db_password=MySuperSecretPass123!" -var="key_name=agency-key"
```

*Replace the values with your actual password and key name.*
