variable "name" {
  type = string
}
variable "cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}
variable "az_count" {
  type    = number
  default = 3
  validation {
    condition     = var.az_count >= 2 && var.az_count <= 4
    error_message = "az_count must be between 2 and 4 for EKS HA."
  }
}
variable "single_nat_gateway" {
  type        = bool
  default     = false
  description = "true = cheaper (dev), false = NAT per AZ (prod HA)"
}
variable "enable_flow_logs" {
  type    = bool
  default = true
}
variable "tags" {
  type    = map(string)
  default = {}
}
