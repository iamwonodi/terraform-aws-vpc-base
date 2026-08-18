# All variable block default value is asigned by the main terraform configuration main.tf file that calls the module it is declared in"
variable "vpc_cidr" {
  description = "CIDR block assigned to the VPC."
  type        = string # The data type (string, number, bool, list, map, object)
  sensitive   = false  # Optional: Set to true to mask the value in terminal logs

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "project_name" {
  description = "Name of the project used when constructing resource names."
  type        = string

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "project_name must not be empty."
  }
}

variable "environment" {
  description = "Environment name used when constructing resource names."
  type        = string

  validation {
    condition     = length(trimspace(var.environment)) > 0
    error_message = "environment must not be empty."
  }
}

variable "availability_zones" {
  description = "Availability Zones in which to create the VPC subnets. If empty, the module uses the first available AZs."
  type        = list(string)
  default     = []
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets. Provide one CIDR block for each Availability Zone."
  type        = list(string)

  validation {
    condition = alltrue([
      for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))
    ])

    error_message = "Every public_subnet_cidrs value must be a valid IPv4 CIDR block."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets. Provide one CIDR block for each Availability Zone."
  type        = list(string)

  validation {
    condition = alltrue([
      for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))
    ])

    error_message = "Every private_subnet_cidrs value must be a valid IPv4 CIDR block."
  }
}

variable "internal_subnet_cidrs" {
  description = "CIDR blocks for internal subnets. Provide one CIDR block for each Availability Zone."
  type        = list(string)

  validation {
    condition = alltrue([
      for cidr in var.internal_subnet_cidrs : can(cidrnetmask(cidr))
    ])

    error_message = "Every internal_subnet_cidrs value must be a valid IPv4 CIDR block."
  }
}

variable "isolated_subnet_cidrs" {
  description = "CIDR blocks for isolated subnets. Provide one CIDR block for each Availability Zone."
  type        = list(string)

  validation {
    condition = alltrue([
      for cidr in var.isolated_subnet_cidrs : can(cidrnetmask(cidr))
    ])

    error_message = "Every isolated_subnet_cidrs value must be a valid IPv4 CIDR block."
  }
}