# Secrets Naming Conventions

Consistent naming allows least-privilege IAM policies and simple automation across environments.

## Patterns
- `openemr/<env>/db/app` — Application-facing database credentials for OpenEMR.
- `openemr/<env>/app/admin` — Administrative credentials for the OpenEMR application.
- Use `<env>` values: `dev`, `stage`, `prod`. Avoid embedding PHI or user identifiers in secret names.

## Environment scoping
- Prefix every secret with the environment to avoid cross-env reads. IAM roles for EC2 instances should be scoped to their environment prefix only.
- Use tagging (e.g., `Environment=dev`, `System=openemr`) to simplify reporting and cleanup.

## Why consistency matters
- Predictable names reduce misconfiguration risk and make automated rotation safer.
- Scoped prefixes make it easy to apply SCPs or IAM policies that deny cross-environment access.
- Clear patterns shorten onboarding time and reduce manual lookups during incidents.
