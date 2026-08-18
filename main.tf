# So this base module is currently best understood as:

# VPC + subnet topology + Internet Gateway

###################################################################################
# VPC RESOURCE
###################################################################################
resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  instance_tenancy     = local.vpc_instance_tenancy
  enable_dns_support   = true # Activates the internal AWS Route 53 resolver engine
  enable_dns_hostnames = true # Tells AWS to assign internal DNS names to your instances

  lifecycle {
    precondition {
      condition = (
        length(var.public_subnet_cidrs) == local.total_az_count &&
        length(var.private_subnet_cidrs) == local.total_az_count &&
        length(var.internal_subnet_cidrs) == local.total_az_count &&
        length(var.isolated_subnet_cidrs) == local.total_az_count
      )

      error_message = "Each subnet CIDR list must contain exactly one CIDR block for every Availability Zone selected by the module."
    }
  }

  tags = {
    Name        = local.vpc_name
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
  }
}

###################################################################################
# SUBNETS RESOURCE - PUBLIC SUBNETS (Spans across all AZs)
# Public IP assignment enabled.
###################################################################################

resource "aws_subnet" "public" {
  count             = local.total_az_count
  vpc_id            = local.vpc_id
  cidr_block        = var.public_subnet_cidrs[count.index]
  availability_zone = local.az_list[count.index]

  # enables automatic public IPv4 address assignment to network interfaces launched into the subnet.
  map_public_ip_on_launch = true

  tags = {
    Name        = "${var.project_name}-${var.environment}-public-${local.az_list[count.index]}"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
    Tier        = "public"
  }
}

###################################################################################
# SUBNETS RESOURCE - PRIVATE SUBNETS (Spans across all AZs)
# No automatic public IP assignment.
# Routing will be provided by the consuming networking layer.
###################################################################################

resource "aws_subnet" "private" {
  count             = local.total_az_count
  vpc_id            = local.vpc_id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = local.az_list[count.index]

  tags = {
    Name        = "${var.project_name}-${var.environment}-private-${local.az_list[count.index]}"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
    Tier        = "private"
  }
}

###################################################################################
# SUBNETS RESOURCE - INTERNAL SUBNETS
# No automatic public IP assignment.
# Intended for application/database workloads that should not receive public
# IPv4 addresses. Internet access depends on routing configured by the
# consuming networking layer.
###################################################################################

resource "aws_subnet" "internal" {
  count             = local.total_az_count
  vpc_id            = local.vpc_id
  cidr_block        = var.internal_subnet_cidrs[count.index]
  availability_zone = local.az_list[count.index]

  tags = {
    Name        = "${var.project_name}-${var.environment}-internal-${local.az_list[count.index]}"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
    Tier        = "internal"
  }
}

###################################################################################
# SUBNETS RESOURCE - ISOLATED SUBNET
# Highly restricted subnet tier.
# No automatic public IP assignment.
# Routing/security controls are managed separately.
###################################################################################

resource "aws_subnet" "isolated" {
  count             = local.total_az_count
  vpc_id            = local.vpc_id
  cidr_block        = var.isolated_subnet_cidrs[count.index]
  availability_zone = local.az_list[count.index]

  tags = {
    Name        = "${var.project_name}-${var.environment}-isolated-${local.az_list[count.index]}"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
    Tier        = "isolated"
  }
}


###################################################################################
# INTERNET GATEWAY RESOURCE
###################################################################################

resource "aws_internet_gateway" "igw" {
  vpc_id = local.vpc_id

  tags = {
    Name        = "${var.project_name}-${var.environment}-igw"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = local.iaas_name
  }
}
