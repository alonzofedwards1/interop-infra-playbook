# Account Bootstrap

These steps establish a secure baseline for each AWS account (dev, stage, prod). The development account serves as the reference; apply the same controls in stage and production with additional review.

## Root email strategy
- Use unique root emails per account, e.g., `aws-root-dev@example.com`, `aws-root-stage@example.com`, `aws-root-prod@example.com`.
- Configure inbox rules to forward root-only alerts to a small security distribution list. Avoid reusing shared project mailboxes for root.
- Never set dev@ as the root email; keep root identities separate from general team aliases.

## MFA requirements
- Immediately enable hardware or virtual MFA on the root user. Record MFA serials in a secured KeePass entry.
- Require MFA for all IAM users by enforcing an account-level IAM policy or AWS Organizations SCP where available.

## Enabling IAM access to billing
- Sign in as root and enable IAM access to billing. This is a one-time root action per account.
- Document the change in an audit log; do not store billing credentials in the repository.

## Creating an IAM admin user
1. Sign in as root and create an IAM group named `Admins` with the AWS-managed `AdministratorAccess` policy.
2. Create an IAM user `alonzo-admin` and add it to `Admins`.
3. Require MFA for `alonzo-admin`. Store the MFA seed or recovery codes in KeePass, not in this repository.
4. Generate an initial password offline and rotate it immediately after first login.

## Mandatory manual steps
- Root MFA enrollment and validation (cannot be automated safely).
- Enabling IAM billing access (root-only, one time per account).
- Initial password delivery for `alonzo-admin` (out-of-band via secure channel).
- Verification of account contact information and alternate contacts.

Automation should begin only after these manual guardrails are in place. Preserve proof of completion in your internal compliance system, not in version control.
