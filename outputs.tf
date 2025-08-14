output "vpc_id" {
  value       = aws_vpc.pgr-vpc.id
  description = "The ID of the created VPC."
  
}
# output "public_subnet_ids" {
#   value       = for subnet in aws_subnet.public : subnet.id
#   description = "List of IDs of the created public subnets."
# }
# output "private_subnet_ids" {
#   value       = aws_subnet.private[*].id
#   description = "List of IDs of the created private subnets."
# }
