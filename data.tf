#  Fetch all active Availability Zones in your active region
data "aws_availability_zones" "available" {
  state = "available" # Filters out any zones currently down for maintenance
}