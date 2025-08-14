variable "env" {
  description = "The environment for which the resources are being created (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"

}
variable "create_ec2_instance" {
  description = "Flag to create an EC2 instance."
  type        = bool
  default     = true

}
variable "create_sg" {
  description = "Flag to create a security group."
  type        = bool
  default     = true

}
variable "create_vpc" {
  description = "Flag to create a VPC."
  type        = bool
  default     = true

}
variable "create_subnet" {
  description = "Flag to create a subnet."
  type        = bool
  default     = true

}
variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance."
  type        = string
  default     = "ami-12345678" # Replace with a valid AMI ID

}

variable "subnets_public" {
  description = "List of public subnets to create."
  type = list(object({
    name       = string
    cidr_block = string
    az         = string
  }))
}
variable "subnets_private" {
  description = "List of private subnets to create."
  type = list(object({
    name       = string
    cidr_block = string
    az         = string
  }))
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC."

}
variable "region" {
  type        = string
  description = "AWS region where resources will be created."
  default     = "us-east-1"

}
variable "vpc_name" {
  type        = string
  description = "Name of the VPC."
  default     = ""

}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "demo-eks-cluster"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.30"
}

variable "iam_role_name" {
  description = "IAM role name for the EKS cluster"
  type        = string
  default     = "eks-cluster-role"
}

variable "create_iam_role" {
  description = "Whether to create IAM role for EKS cluster"
  type        = bool
  default     = true
}

variable "cluster_endpoint_private_access" {
  description = "Enable private access to the EKS cluster endpoint"
  type        = bool
  default     = true
}

variable "cluster_endpoint_public_access" {
  description = "Enable public access to the EKS cluster endpoint"
  type        = bool
  default     = true
}

variable "cluster_security_group_name" {
  description = "Name for the cluster security group"
  type        = string
  default     = "eks-cluster-sg"
}

# variable "vpc_id" {
#   description = "VPC ID for the EKS cluster"
#   type        = string
# }

# variable "public_subnet_ids" {
#   description = "List of public subnet IDs"
#   type        = list(string)
# }

variable "enable_cluster_creator_admin_permissions" {
  description = "Grant admin access to the cluster creator"
  type        = bool
  default     = true
}

variable "node_group_instance_type" {
  description = "Instance type for EKS managed node group"
  type        = list(string)
  default     = ["m5.xlarge"]
}

variable "node_group_min_size" {
  description = "Minimum number of nodes in the node group"
  type        = number
  default     = 1
}

variable "node_group_max_size" {
  description = "Maximum number of nodes in the node group"
  type        = number
  default     = 2
}

variable "node_group_desired_size" {
  description = "Desired number of nodes in the node group"
  type        = number
  default     = 1
}

variable "enable_irsa" {
  description = "Enable IAM roles for service accounts (IRSA)"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to the resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Terraform   = "true"
  }
}

