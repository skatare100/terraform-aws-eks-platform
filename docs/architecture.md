# Architecture notes

Modules are environment-agnostic; environments only pass variables. State is per-environment (S3 + DynamoDB locking, commented until the bucket exists). Secrets encryption uses a dedicated KMS key with rotation. Control-plane logs go to CloudWatch with retention. IRSA OIDC provider is created with the cluster so workloads never need node-wide AWS permissions.
