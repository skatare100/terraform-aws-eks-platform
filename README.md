# Terraform AWS EKS Platform

Production-style AWS EKS platform by **Sourav Katare**, built with reusable Terraform modules: VPC networking, EKS cluster with managed node groups, IRSA-ready IAM, cluster addons, and dev/prod environments — validated in CI with `terraform fmt`, `validate`, tflint and Checkov. No cloud resources are created by CI; plan/validate only.

> Building systems that don't wake me up at 3 a.m.

## Architecture
```
                         ┌──────────────────────── VPC (3 AZs) ────────────────────────┐
Internet ── IGW ── public subnets (ALB, NAT)        private subnets (EKS nodes, pods)
                         └──────────────┬──────────────────────────────────────────────┘
                                  EKS control plane (managed)
                          managed node groups · IRSA · addons (vpc-cni, coredns, kube-proxy, ebs-csi)
Terraform modules: modules/vpc · modules/eks · modules/addons
Environments: environments/dev (small, 1 NAT) · environments/prod (HA, NAT per AZ)
```

## Quick start
```bash
cd environments/dev
terraform init
terraform plan    # review — nothing is created by plan
# terraform apply # only when you mean it, with your AWS credentials
aws eks update-kubeconfig --name dev-eks --region ap-south-1
kubectl get nodes
```

## Design decisions (interview-ready)
- **Private nodes, public ALB**: nodes in private subnets; only load balancers face the internet.
- **IRSA over node IAM**: pods get least-privilege AWS permissions via OIDC, not broad node roles.
- **NAT cost vs HA**: dev uses one NAT gateway; prod uses one per AZ — explicit variable, documented trade-off.
- **Pinned everything**: Terraform and AWS provider versions pinned; addons versioned.
- **Policy checks in CI**: Checkov + tflint catch public endpoints, unencrypted volumes and tagging drift before merge.
- **Tagging standard**: every resource carries Project/Environment/Owner/ManagedBy for cost allocation.

## Skills demonstrated
Terraform modules & environments, AWS VPC/EKS/IAM, Kubernetes platform engineering, CI validation, security scanning, cost-aware architecture.
