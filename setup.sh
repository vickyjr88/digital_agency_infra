#!/bin/bash
# Quick Start Script for Infrastructure Deployment

echo "🚀 Digital Agency Infrastructure Setup"
echo "========================================"
echo ""

# Check if AWS CLI is configured
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS CLI is not configured. Please run 'aws configure' first."
    exit 1
fi

# Get current region
CURRENT_REGION=$(aws configure get region)
echo "✅ AWS CLI configured"
echo "📍 Current region: $CURRENT_REGION"
echo ""

# Check for key pairs in the region
echo "🔑 Checking for SSH key pairs in $CURRENT_REGION..."
KEY_PAIRS=$(aws ec2 describe-key-pairs --region $CURRENT_REGION --query 'KeyPairs[*].KeyName' --output text)

if [ -z "$KEY_PAIRS" ]; then
    echo "⚠️  No key pairs found in $CURRENT_REGION"
    echo ""
    echo "Please create a key pair:"
    echo "1. Go to: https://console.aws.amazon.com/ec2/v2/home?region=$CURRENT_REGION#KeyPairs:"
    echo "2. Click 'Create key pair'"
    echo "3. Name it 'agency-key' and download the .pem file"
    echo ""
    exit 1
else
    echo "✅ Found key pairs: $KEY_PAIRS"
fi

echo ""
echo "Ready to deploy! Run:"
echo ""
echo "  terraform init"
echo "  terraform apply -var=\"db_password=YOUR_SECURE_PASSWORD\" -var=\"key_name=YOUR_KEY_NAME\""
echo ""
