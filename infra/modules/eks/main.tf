module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # Public API endpoint so kubectl works from your laptop, limited to your IP.
  # CI never talks to the cluster: Argo CD pulls from Git, so nothing else needs access.
  endpoint_public_access       = true
  endpoint_public_access_cidrs = var.endpoint_public_access_cidrs

  # Access entry: the IAM role that creates the cluster becomes cluster-admin.
  # This replaces the old aws-auth ConfigMap.
  enable_cluster_creator_admin_permissions = true

  # We use EKS Pod Identity for pod permissions, so we don't need the IRSA OIDC provider.
  enable_irsa = false

  # Control-plane audit logs, kept 7 days in dev to keep CloudWatch cheap.
  enabled_log_types                      = ["api", "audit", "authenticator"]
  cloudwatch_log_group_retention_in_days = 7

  # Dev gets destroyed every session, so the cluster must be deletable.
  deletion_protection = false

  # Core add-ons, managed and versioned by EKS.
  # before_compute = true installs them before nodes join, so nodes get pod networking
  # and Pod Identity from the first boot.
  addons = {
    vpc-cni = {
      before_compute = true
    }
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    coredns    = {}
  }

  eks_managed_node_groups = {
    default = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = var.node_instance_types
      capacity_type  = var.node_capacity_type

      min_size     = var.node_min_size
      max_size     = var.node_max_size
      desired_size = var.node_desired_size

      labels = {
        role = "general"
      }
    }
  }

  tags = var.tags
}