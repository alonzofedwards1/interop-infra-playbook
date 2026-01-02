# Security Groups

Security groups separate ingress for the control plane and OpenEMR instances. All environments should apply the same patterns with environment-specific CIDR restrictions.

## Control-plane security group
- **Name:** `sg-control-plane-<env>`
- **Ingress:**
  - TCP 80 from `0.0.0.0/0` (HTTP via nginx, optional if redirecting to 443 only)
  - TCP 443 from `0.0.0.0/0` (HTTPS via nginx)
  - TCP 22 from approved admin CIDRs only (e.g., VPN ranges). Consider replacing with SSM Session Manager.
- **Egress:** Allow all outbound to enable package installs and outbound API calls. Restrict further if compliance requires.
- **Rationale:** Only nginx is internet-facing. Backend services stay private on localhost.

## OpenEMR security group
- **Name:** `sg-openemr-<env>`
- **Ingress:**
  - TCP 22 from approved admin CIDRs only.
  - Application port (e.g., 443) from the control-plane security group to allow proxied traffic.
- **Egress:** Allow outbound to patch repositories, S3, and Secrets Manager endpoints. Limit to VPC endpoints where possible.
- **Rationale:** OpenEMR should never expose application ports publicly. All user access goes through the control plane.

## General guidance
- Avoid wide CIDR ranges. Use VPN or bastion-host CIDRs where possible.
- Keep rules symmetrical across dev, stage, and prod; only the allowed CIDRs or VPC IDs should differ.
- Review security group changes during change management and confirm no application ports are internet-accessible.
