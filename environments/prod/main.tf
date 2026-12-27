terraform {
  required_version = ">= 1.6, < 2.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.80" }
    tls = { source = "hashicorp/tls", version = "~> 4.0" }
  }
  # Remote state (configure per account):
  # backend "s3" { bucket = "sourav-terraform-state", key = "eks/prod/terraform.tfstate", region = "ap-south-1", dynamodb_table = "terraform-locks", encrypt = true }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project     = "eks-platform"
      Environment = "prod"
      Owner       = "sourav-katare"
      ManagedBy   = "terraform"
    }
  }
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

module "vpc" {
  source             = "../../modules/vpc"
  name               = "prod"
  single_nat_gateway = false
}

module "eks" {
  source                 = "../../modules/eks"
  cluster_name           = "prod-eks"
  private_subnet_ids     = module.vpc.private_subnet_ids
  endpoint_public_access = false
  public_access_cidrs    = []
  node_groups = {
    general = { instance_types = ["m6i.large"], capacity_type = "ON_DEMAND", desired_size = 3, min_size = 3, max_size = 9 }
    spot    = { instance_types = ["m6i.large", "m5.large"], capacity_type = "SPOT", desired_size = 2, min_size = 0, max_size = 6, labels = { capacity = "spot" } }
  }
}

module "addons" {
  source       = "../../modules/addons"
  cluster_name = module.eks.cluster_name
}

output "cluster_name" { value = module.eks.cluster_name }
output "update_kubeconfig" { value = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}" }
