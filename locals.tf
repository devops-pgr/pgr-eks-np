locals {
  subnet_public = {
    for subnet_details in var.subnets_public : subnet_details.name => subnet_details
  }
}

locals {
  subnet_private = {
    for subnet_details in var.subnets_private : subnet_details.name => subnet_details
  }
}