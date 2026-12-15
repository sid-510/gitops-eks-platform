variable "cluster_name" {
  type = string
}

variable "kubernetes_version" {
  description = "EKS minor version, e.g. 1.36. Check what's in standard support before changing."
  type        = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  description = "Private subnets for the nodes and control-plane network interfaces."
  type        = list(string)
}

variable "endpoint_public_access_cidrs" {
  description = "Who can reach the Kubernetes API over the internet. Keep it to your own IP."
  type        = list(string)
}

variable "node_instance_types" {
  type    = list(string)
  default = ["m7i-flex.large"]
}

variable "node_capacity_type" {
  description = "ON_DEMAND or SPOT."
  type        = string
  default     = "ON_DEMAND"
}

variable "node_min_size" {
  type    = number
  default = 2
}

variable "node_max_size" {
  type    = number
  default = 3
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "tags" {
  type    = map(string)
  default = {}
}