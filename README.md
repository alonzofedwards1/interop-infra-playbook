# Interop Infrastructure Playbook

This repository is a documentation-first, replayable infrastructure bootstrap for a multi-account AWS setup. It focuses on establishing a clear, repeatable pattern for dev, stage, and production environments without embedding application code or secrets. The goal is to provide a safe, professional, and reusable starting point for EC2-based deployments where every environment follows the same documented steps.

## Environment model
- **Development (dev):** Reference implementation that validates patterns and automation.
- **Staging (stage):** Replays the dev steps with the same controls to mirror production as closely as possible.
- **Production (prod):** Follows the same playbook with heightened review and change control. No environment-specific shortcuts are documented here.

## What this repo is (and is not)
- **Is:** A set of instructions, patterns, and example scripts to stand up EC2-based infrastructure across multiple AWS accounts.
- **Is not:** A place to store secrets, SSH keys, TLS private keys, KeePass vaults, or any credentials. Every secret in this repository is a placeholder string intended to be replaced at runtime or via secure channels.

## Secrets handling
- **AWS Secrets Manager** stores runtime application secrets (database credentials, API tokens). Access is granted via IAM roles attached to EC2 instances.
- **KeePass** stores human credentials (break-glass admin passwords, local admin accounts). KeePass databases are never committed to version control; reference them via out-of-band documentation.

## Scope and safety
- nginx is the only public ingress. Application ports stay private and bind to localhost where possible.
- OpenEMR runs on its own isolated EC2 instance. Mirth Connect and supporting APIs run on a separate control-plane EC2 instance.
- nip.io subdomains support development DNS without additional public DNS records.
- No protected health information (PHI) naming assumptions are used; environment prefixes keep resources organized without revealing data context.
