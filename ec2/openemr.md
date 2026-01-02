# OpenEMR EC2

This EC2 instance hosts OpenEMR in isolation from integration services. Keep ingress minimal and rely on private networking for any interactions with the control plane.

## Purpose
- Run OpenEMR with no colocated Mirth Connect or custom APIs.
- Provide a controlled boundary where only necessary traffic is allowed from the control plane or administrative networks.

## Deployment pattern
- Use a Docker-based installation for OpenEMR to simplify upgrades and backups.
- Attach an IAM role that grants scoped read access to Secrets Manager for database credentials and administrative accounts.
- Pull database and admin credentials at runtime from Secrets Manager; never bake them into AMIs or user data.

## Security posture
- No public access by default. Avoid assigning a public IP unless temporarily needed for break-glass troubleshooting.
- Restrict SSH to a tightly controlled CIDR via security groups and consider SSM Session Manager as an alternative.
- Only allow application traffic from the control-plane security group over defined ports (e.g., HTTPS 443 if exposed internally).

## Operations
- Store backups and logs in S3 using instance roles; do not embed keys in scripts.
- Use nip.io only in dev when a temporary public endpoint is required for testing, and tear it down after use.
- Keep user data minimal and rely on configuration management for package installation and patching.
