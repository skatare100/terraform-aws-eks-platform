# Interview talking points

- Module boundaries: VPC / EKS / addons, environments as thin variable layers.
- IRSA vs node IAM: least privilege per workload.
- NAT gateway trade-off: cost in dev, HA in prod — one variable.
- Security: private endpoint in prod, KMS secrets encryption, flow logs, Checkov in CI.
- State: S3 backend + DynamoDB locking, one state per environment.
- Next: Karpenter, Argo CD bootstrap, External Secrets, cost dashboards.
