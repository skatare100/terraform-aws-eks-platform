variable "cluster_name" {
  type = string
}
variable "kubernetes_version" {
  type    = string
  default = "1.31"
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "endpoint_public_access" {
  type    = bool
  default = false
}
variable "public_access_cidrs" {
  type    = list(string)
  default = []
}
variable "log_retention_days" {
  type    = number
  default = 30
}
variable "node_groups" {
  type = map(object({
    instance_types = list(string)
    capacity_type  = string
    desired_size   = number
    min_size       = number
    max_size       = number
    labels         = optional(map(string), {})
  }))
}
variable "tags" {
  type    = map(string)
  default = {}
}
