module "vpc" {
  source = "../../modules/vpc"

  # Basic configuration
  project_name = "myproject"
  environment  = "dev"
  vpc_cidr     = "10.0.0.0/16"

  # Availability Zones (Singapore)
  availability_zones = [
    "ap-southeast-1a",
    "ap-southeast-1b"
  ]

  # Subnet CIDRs
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24"]
  database_subnet_cidrs = ["10.0.21.0/24", "10.0.22.0/24"]

  # Cost optimization for dev
  single_nat_gateway = true  # $32/month instead of $64/month
  enable_flow_logs   = false # Save $2/month
}