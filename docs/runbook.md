# Runbook — EKS platform

1. Nodes NotReady: check node group ASG, VPC CNI addon, subnet IP exhaustion.
2. Pods Pending: HPA/cluster-autoscaler, node capacity, taints/labels (spot pool).
3. API unreachable: endpoint access settings, security groups, `aws eks describe-cluster`.
4. Upgrade: bump `kubernetes_version` one minor at a time, update addons, drain via node group update (max_unavailable=1).
5. Rollback infra change: revert Git commit, `terraform plan`, apply the revert.
