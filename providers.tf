provider "aws" {
  region = var.region
}

##############################
# EKS Cluster Data Resources
##############################

# data "aws_eks_cluster" "eks" {
#   name = module.eks.cluster_name
# }

data "aws_eks_cluster_auth" "eks" {
  name = module.eks.cluster_name
}

##############################
# Kubernetes Provider
##############################

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  token                  = data.aws_eks_cluster_auth.eks.token
}


##############################
# Helm Provider
##############################

# provider "helm" {
#   kubernetes = {
#     host                   = data.aws_eks_cluster.eks.endpoint
#     cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks.certificate_authority[0].data)
#     token                  = data.aws_eks_cluster_auth.eks.token
#   }
# }
