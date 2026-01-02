#!/usr/bin/env bash
set -euo pipefail

# Example script to create development secrets in AWS Secrets Manager.
# Intended for bootstrapping dev only. Replace placeholder values via CI/CD before use in stage/prod.
# Requirements:
# - AWS CLI v2 configured with appropriate profile and region
# - Environment variables set: AWS_PROFILE, AWS_REGION

: "${AWS_PROFILE:?Set AWS_PROFILE}" 
: "${AWS_REGION:?Set AWS_REGION}" 

ENVIRONMENT=${ENVIRONMENT:-dev}

create_secret() {
  local name="$1"
  local secret_string="$2"
  echo "Creating secret ${name}"
  aws secretsmanager create-secret \
    --profile "$AWS_PROFILE" \
    --region "$AWS_REGION" \
    --name "$name" \
    --secret-string "$secret_string" \
    --description "${ENVIRONMENT} bootstrap placeholder" \
    --tags Key=Environment,Value="$ENVIRONMENT" Key=System,Value=openemr \
    --no-cli-pager
}

create_secret "openemr/${ENVIRONMENT}/db/app" '{"db_username":"openemr_app","db_password":"CHANGE_ME_DEV","db_host":"openemr-dev.cluster-xxxx.us-east-1.rds.amazonaws.com","db_name":"openemr"}'
create_secret "openemr/${ENVIRONMENT}/app/admin" '{"admin_username":"interop-admin","admin_password":"ROTATE_ME","support_email":"aws-alerts-${ENVIRONMENT}@example.com"}'
