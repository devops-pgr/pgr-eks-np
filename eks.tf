module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version = "~> 20.31"
  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  iam_role_name = var.iam_role_name
  create_iam_role = var.create_iam_role
  cluster_endpoint_private_access = var.cluster_endpoint_private_access
  cluster_endpoint_public_access  = var.cluster_endpoint_public_access
  # cluster_security_group_id = "eks-cluster-sg" # Use the security group created in t3_security_group.tf
  cluster_security_group_name = var.cluster_security_group_name
  vpc_id          = aws_vpc.pgr-vpc.id
  subnet_ids = [
    for subnet in aws_subnet.public : subnet.id
  ]
  cluster_security_group_additional_rules = {
    ingress-rules = {
      description = "Allow all traffic from the VPC"
      from_port   = 0
      to_port     = 65535 # Allow all ports
      protocol    = "tcp" # All protocols
      type        = "ingress"
      cidr_blocks = ["0.0.0.0/0"] # Allow traffic from the VPC CIDR block
    }
  }
  
  create_kms_key = false  # Disable KMS key creation for EKS
  enable_kms_key_rotation = false  # Disable KMS key rotation
  attach_cluster_encryption_policy = false  # Disable cluster encryption policy attachment
  cluster_encryption_config = {}
  cluster_addons = {}
  node_security_group_additional_rules = {
    ingress-rules = {
      description = "Allow all traffic from the VPC"
      from_port   = 0
      to_port     = 65535 # Allow all ports
      protocol    = "tcp" # All protocols
      type        = "ingress"
      cidr_blocks = ["0.0.0.0/0"] # Allow traffic from the VPC CIDR block
    }
  }
  enable_cluster_creator_admin_permissions = var.enable_cluster_creator_admin_permissions
 
  eks_managed_node_group_defaults = {
    ami_type = "AL2023_x86_64_STANDARD"  # Use AL2023 as the default AMI type
    instance_types = ["m5.xlarge"]  # Default instance type for managed node groups
    iam_role_attach_cni_policy = true  # Attach the CNI policy to the node group IAM role
    
  }
  eks_managed_node_groups = {
    node-group-1 = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["m5.xlarge"]

      min_size     = 1
      max_size     = 2
      desired_size = 1
    }
  }
  enable_irsa = var.enable_irsa # Required for ALB Controller (OIDC + IAM role)

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
  depends_on = [ aws_eip.pgr-eip, aws_internet_gateway.pgr-igw, aws_nat_gateway.pgr-nat-gw , aws_vpc.pgr-vpc, aws_route_table.pgr-rt, aws_route_table.public, aws_route_table.private]
  
}
