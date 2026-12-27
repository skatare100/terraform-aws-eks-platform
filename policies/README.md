# Policies

Checkov runs in CI (soft-fail while baselining). Target rules: no public EKS endpoint in prod, KMS encryption for secrets, VPC flow logs enabled, no 0.0.0.0/0 security-group ingress, mandatory tags via provider default_tags.
