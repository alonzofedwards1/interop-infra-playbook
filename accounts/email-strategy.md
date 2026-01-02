# Email Strategy

Clear email separation prevents privilege confusion and keeps notifications actionable.

## Address types
- **Root addresses:** Dedicated per account (e.g., `aws-root-dev@example.com`). Used only for root logins and recovery. Forward selectively to a security distribution list.
- **Billing addresses:** Separate from root (e.g., `aws-billing-dev@example.com`). Receives invoices and cost alerts. Grant IAM billing access rather than sharing inboxes.
- **Alert addresses:** For CloudWatch, GuardDuty, Security Hub, and budget notifications (e.g., `aws-alerts-dev@example.com`). Route into ticketing for traceability.

## Why dev@ is not root
- Using generic aliases like `dev@` for root blurs ownership and increases the risk of uncontrolled access.
- Dedicated root addresses make rotation and incident response clearer and isolate high-privilege credentials from broad distribution lists.

## Recommended alias patterns
- `aws-root-<env>@example.com`
- `aws-billing-<env>@example.com`
- `aws-alerts-<env>@example.com`

Document mailbox ownership and forwarding rules in your internal runbook. Keep recovery workflows out of source control.
