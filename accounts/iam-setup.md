# IAM Setup

IAM standards should be identical across dev, stage, and prod. Avoid using the root user except for mandatory account-wide settings.

## Groups
- **Admins:** Grants `AdministratorAccess`. Membership should be limited to operational leads. Use `alonzo-admin` as the canonical administrative identity.
- **ReadOnly:** Grants `ReadOnlyAccess`. Assign to auditors, support engineers, or automation that only needs inventory visibility.

## Users
- **alonzo-admin:** Member of `Admins`, MFA required. Use only for administrative tasks, not daily development work.

## MFA enforcement
- Require MFA on every IAM user via an IAM policy or AWS Organizations SCP. Validate MFA during onboarding and re-validate during quarterly access reviews.
- Deny console login without MFA and restrict creation of access keys unless explicitly required and time-bound.

## Root usage warning
- Daily root usage is prohibited. Root is reserved for break-glass and account configuration that cannot be delegated.
- Keep root access paths documented in a controlled KeePass entry; do not share credentials in tickets or chat.
