# Architecture Decisions

## EC2 over ECS (for now)
We prioritize speed of delivery and simplicity. EC2 provides a low-friction path for teams with existing VM management skills. Containers are used locally on EC2, setting the stage for a future migration to ECS once operational maturity and cost modeling are ready.

## Multi-account over multi-instance
Separate AWS accounts for dev, stage, and prod create clear blast-radius boundaries for billing, IAM, and networking. It prevents accidental cross-environment access and simplifies incident response compared to a single account with multiple instances.

## Mirth on the control plane
Mirth Connect sits alongside APIs and nginx to keep integration logic near ingress. This reduces cross-instance chatter and simplifies certificate management. Isolation still exists via localhost bindings and internal security groups.

## OpenEMR isolation
OpenEMR runs on its own EC2 instance to limit exposure and keep PHI-handling components separated from integration services. This aids compliance reviews and reduces the impact of changes to Mirth or APIs.

## nip.io in development
nip.io allows rapid DNS testing without modifying Route 53. It keeps dev agility high while ensuring that stage and prod rely on managed DNS with tighter controls.
