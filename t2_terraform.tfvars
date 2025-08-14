# This file contains the variables for the Terraform configuration

region = "us-east-1"
#=========== VPC ==============

vpc_cidr = "192.168.0.0/16"
vpc_name = "pgr-vpc"
#=========== Subnets ==============
subnets_public = [
  {
    name       = "pgr-public-subnet-1"
    cidr_block = "192.168.1.0/24"
    az         = "us-east-1a"
  },
  {
    name       = "pgr-public-subnet-2"
    cidr_block = "192.168.2.0/24"
    az         = "us-east-1b"
}]

subnets_private = [

  {
    name       = "pgr-private-subnet-1"
    cidr_block = "192.168.3.0/24"
    az         = "us-east-1a"
  },
  {
    name       = "pgr-private-subnet-2"
    cidr_block = "192.168.4.0/24"
    az         = "us-east-1b"
}]

############ EKS =============
# General cluster settings
cluster_name  = "demo-eks-cluster"
cluster_version = "1.30"
iam_role_name = "eks-cluster-role"
create_iam_role = true

# Endpoint access
cluster_endpoint_private_access = true
cluster_endpoint_public_access  = true

# Security group
cluster_security_group_name = "eks-cluster-sg"


# Node group config
node_group_instance_type = ["m5.xlarge"]
node_group_min_size      = 1
node_group_max_size      = 2
node_group_desired_size  = 1

# Permissions
enable_irsa = true
enable_cluster_creator_admin_permissions = true

# Tags
tags = {
  Environment = "dev"
  Terraform   = "true"
}
