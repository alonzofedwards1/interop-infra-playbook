#!/usr/bin/env bash
set -euo pipefail

# Skeleton script for launching EC2 instances for the control plane or OpenEMR.
# This script does not embed secrets and must be parameterized before use.

: "${AWS_PROFILE:?Set AWS_PROFILE}" 
: "${AWS_REGION:?Set AWS_REGION}" 
: "${AMI_ID:?Set AMI_ID}" 
: "${INSTANCE_TYPE:?Set INSTANCE_TYPE}" 
: "${KEY_NAME:?Set KEY_NAME}" 
: "${SECURITY_GROUP_IDS:?Set SECURITY_GROUP_IDS as comma-separated list}" 
: "${SUBNET_ID:?Set SUBNET_ID}" 

ENVIRONMENT=${ENVIRONMENT:-dev}
ROLE_NAME=${ROLE_NAME:-"ec2-${ENVIRONMENT}-interop"}
USER_DATA_FILE=${USER_DATA_FILE:-""}

EXTRA_ARGS=()
if [[ -n "$USER_DATA_FILE" ]]; then
  EXTRA_ARGS+=("--user-data" "file://$USER_DATA_FILE")
fi

PROFILE_ARN=$(aws iam get-instance-profile \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --instance-profile-name "$ROLE_NAME" \
  --query 'InstanceProfile.Arn' \
  --output text)

echo "Launching EC2 in ${ENVIRONMENT} using AMI ${AMI_ID}"

aws ec2 run-instances \
  --profile "$AWS_PROFILE" \
  --region "$AWS_REGION" \
  --image-id "$AMI_ID" \
  --instance-type "$INSTANCE_TYPE" \
  --key-name "$KEY_NAME" \
  --iam-instance-profile Arn="$PROFILE_ARN" \
  --security-group-ids $(echo "$SECURITY_GROUP_IDS" | tr ',' ' ') \
  --subnet-id "$SUBNET_ID" \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=interop-${ENVIRONMENT}}, {Key=Environment,Value=${ENVIRONMENT}}]" \
  "${EXTRA_ARGS[@]}"

echo "Instance launch initiated. Use aws ec2 describe-instances to track state."
