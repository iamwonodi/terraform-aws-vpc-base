locals {
  iaas_name            = "Terraform"
  vpc_instance_tenancy = "default"
  vpc_name             = "${var.project_name}-vpc"
  vpc_id               = aws_vpc.this.id

  # Bonus Best Practice: You can also calculate your total AZ count here
  default_az_count = min(3, length(data.aws_availability_zones.available.names))

  az_list = length(var.availability_zones) > 0 ? var.availability_zones : slice(data.aws_availability_zones.available.names, 0, local.default_az_count)

  total_az_count = length(local.az_list)

}