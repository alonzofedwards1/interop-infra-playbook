# AWS Secrets Manager Usage

AWS Secrets Manager stores runtime secrets needed by services on EC2. Secrets are fetched at runtime using IAM roles; no secret values live in this repository.

## What belongs in Secrets Manager
- Database credentials for OpenEMR and supporting services.
- API tokens and TLS private keys for interop-control-api and telemetry-api.
- Application admin accounts that need periodic rotation.

## What must never go in Secrets Manager
- Human break-glass credentials (store in KeePass instead).
- SSH private keys or PEM files; use AWS Systems Manager Session Manager or key pairs managed outside source control.
- Source code or configuration archives.

## IAM role usage
- Attach instance profiles to EC2 instances that allow read access to the environment-specific Secrets Manager path (e.g., `openemr/dev/*`).
- Use least privilege policies that scope by secret prefix and deny wildcard write unless needed for rotation workflows.

## Example secret structures (placeholders only)
```json
{
  "db_username": "openemr_app",
  "db_password": "CHANGEME_DEV_ONLY",
  "db_host": "openemr-dev.cluster-xxxx.us-east-1.rds.amazonaws.com",
  "db_name": "openemr"
}
```

```json
{
  "admin_username": "interop-admin",
  "admin_password": "ROTATE_ME",
  "support_email": "aws-alerts-dev@example.com"
}
```

Replace placeholder strings at deployment time using secure pipelines. Do not commit real values.
