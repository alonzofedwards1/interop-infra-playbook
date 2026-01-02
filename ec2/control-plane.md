# Control Plane EC2

The control-plane EC2 instance hosts shared ingress and integration services. It should be deployed identically across dev, stage, and prod, with configuration injected via AWS Secrets Manager and parameterized user data.

## Purpose
- Provide a single public ingress through nginx on ports 80/443.
- Run interop services:
  - `nginx` (reverse proxy and TLS termination)
  - `interop-control-api`
  - `telemetry-api`
  - `Mirth Connect`
  - React-based user interfaces
- Centralize logging and metrics collection for downstream forwarding.

## Port strategy
- Only ports **80** and **443** are exposed publicly through the control-plane security group.
- Backend services bind to `127.0.0.1` or the instance's private IP. Mirth Connect and APIs listen on loopback ports (e.g., 8080, 8443) and are proxied by nginx.
- SSH (port 22) is restricted to a small set of administrative IPs via a separate security group rule.

## Service binding
- nginx proxies requests to internal services on localhost to avoid lateral movement risks.
- Systemd units for APIs should include `ListenAddress=127.0.0.1` or equivalent container network bindings.
- Use instance metadata to scope environment variables and Secrets Manager ARNs per environment.

## Deployment notes
- Start with EC2 user data that installs nginx, Docker, and monitoring agents.
- Attach an IAM role allowing read-only access to the environment's Secrets Manager namespace.
- For dev, use nip.io subdomains (e.g., `interop.dev.<public-ip>.nip.io`) for testing without Route 53 changes.

## Future evolution
- The control plane is intentionally EC2-based today. Plan to migrate ingress to an Application Load Balancer and backend services to ECS once container maturity and budgeting allow.
- Keep security groups and IAM roles modular so they can be reused by ALB/ECS in later phases.
