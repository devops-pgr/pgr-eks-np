module "aws_auth" {
  source  = "github.com/terraform-aws-modules/terraform-aws-eks//modules/aws-auth?ref=v20.13.0"
  manage_aws_auth_configmap = true
  depends_on = [module.eks]

  aws_auth_roles = [
    for group_name, group in module.eks.eks_managed_node_groups : {
      rolearn  = group.iam_role_arn
      username = "system:node:{{EC2PrivateDNSName}}"
      groups   = ["system:bootstrappers", "system:nodes"]
    }
  ]

  aws_auth_users = [
    {
      userarn  = "arn:aws:iam::851725172472:user/devops"
      username = "devops"
      groups   = ["system:masters"]
    }
  ]
}
