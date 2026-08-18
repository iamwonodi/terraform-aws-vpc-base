# modules/networking/outputs.tf

output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "CIDR block assigned to the VPC."
  value       = aws_vpc.this.cidr_block
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway attached to the VPC."
  value       = aws_internet_gateway.igw.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = aws_subnet.private[*].id
}

output "internal_subnet_ids" {
  description = "IDs of the internal subnets."
  value       = aws_subnet.internal[*].id
}


output "isolated_subnet_ids" {
  description = "IDs of the isolated subnets."
  value       = aws_subnet.isolated[*].id
}

output "detected_aws_region_details" {
  description = "The details of the automated region deployment"
  value = {
    total_zones_found = local.total_az_count
    list_of_zones     = local.az_list
  }
}
