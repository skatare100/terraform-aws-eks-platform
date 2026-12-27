variable "cluster_name" {
  type = string
}
variable "addons" {
  type = map(string)
  default = {
    vpc-cni            = "v1.19.2-eksbuild.1"
    coredns            = "v1.11.4-eksbuild.2"
    kube-proxy         = "v1.31.3-eksbuild.2"
    aws-ebs-csi-driver = "v1.38.1-eksbuild.1"
  }
}
resource "aws_eks_addon" "this" {
  for_each                    = var.addons
  cluster_name                = var.cluster_name
  addon_name                  = each.key
  addon_version               = each.value
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "PRESERVE"
}
output "addon_names" { value = keys(aws_eks_addon.this) }
