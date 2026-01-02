#!/usr/bin/env bash
set -euo pipefail

# Example script for creating security groups for the control plane and OpenEMR.
# This script uses placeholders and must be parameterized before use.
# Requirements:
# - AWS CLI v2 configured with appropriate profile and region
# - Environment variables set: AWS_PROFILE, AWS_REGION, VPC_ID, ADMIN_CIDR
# - Optional: CONTROL_PLANE_SG_NAME, OPENEMR_SG_NAME

: "${AWS_PROFILE:?Set AWS_PROFILE}" 
: "${AWS_REGION:?Set AWS_REGION}" 
: "${VPC_ID:?Set VPC_ID}" 
: "${ADMIN_CIDR:?Set ADMIN_CIDR}" 

CONTROL_PLANE_SG_NAME=${CONTROL_PLANE_SG_NAME:-"sg-control-plane-${ENVIRONMENT:-dev}"}
OPENEMR_SG_NAME=${OPENEMR_SG_NAME:-"sg-openemr-${ENVIRONMENT:-dev}"}

echo "Creating control-plane security group: ${CONTROL_PLANE_SG_NAME}"
CONTROL_PLANE_SG_ID=$(aws ec2 create-security-group \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --vpc-id "$VPC_ID" \
  --group-name "$CONTROL_PLANE_SG_NAME" \
  --description "Control plane ingress for ${ENVIRONMENT:-dev}" \
  --query 'GroupId' \
  --output text)

echo "Authorizing HTTP/HTTPS ingress"
aws ec2 authorize-security-group-ingress \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --group-id "$CONTROL_PLANE_SG_ID" \
  --ip-permissions 'IpProtocol=tcp,FromPort=80,ToPort=80,IpRanges=[{CidrIp=0.0.0.0/0,Description="HTTP"}]' \
                   'IpProtocol=tcp,FromPort=443,ToPort=443,IpRanges=[{CidrIp=0.0.0.0/0,Description="HTTPS"}]'

echo "Authorizing SSH ingress for admins"
aws ec2 authorize-security-group-ingress \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --group-id "$CONTROL_PLANE_SG_ID" \
  --ip-permissions "IpProtocol=tcp,FromPort=22,ToPort=22,IpRanges=[{CidrIp=${ADMIN_CIDR},Description='Admin SSH'}]"

echo "Creating OpenEMR security group: ${OPENEMR_SG_NAME}"
OPENEMR_SG_ID=$(aws ec2 create-security-group \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --vpc-id "$VPC_ID" \
  --group-name "$OPENEMR_SG_NAME" \
  --description "OpenEMR ingress for ${ENVIRONMENT:-dev}" \
  --query 'GroupId' \
  --output text)

echo "Authorizing SSH ingress for admins"
aws ec2 authorize-security-group-ingress \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --group-id "$OPENEMR_SG_ID" \
  --ip-permissions "IpProtocol=tcp,FromPort=22,ToPort=22,IpRanges=[{CidrIp=${ADMIN_CIDR},Description='Admin SSH'}]"

echo "Authorizing app ingress from control-plane security group"
aws ec2 authorize-security-group-ingress \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --group-id "$OPENEMR_SG_ID" \
  --ip-permissions "IpProtocol=tcp,FromPort=443,ToPort=443,UserIdGroupPairs=[{GroupId=${CONTROL_PLANE_SG_ID},Description='Control plane HTTPS'}]"

echo "Control-plane SG: ${CONTROL_PLANE_SG_ID}"
echo "OpenEMR SG: ${OPENEMR_SG_ID}"
