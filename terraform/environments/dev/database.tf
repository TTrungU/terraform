module "rds" {
  source = "../../modules/rds"

  environment  = var.environment
  project_name = var.project_name

  # Network
  vpc_id                     = module.vpc.vpc_id
  database_subnet_ids        = module.vpc.database_subnet_ids
  database_security_group_id = module.vpc.database_security_group_id
  app_security_group_id      = module.vpc.app_security_group_id

  # Database configuration
  engine_version    = "16.3"
  instance_class    = "db.t3.micro" # Dev: t3.micro, Prod: t3.medium+
  allocated_storage = 20

  # Credentials
  db_name     = "${var.project_name}_${var.environment}"
  db_username = var.db_username
  db_password = var.db_password

  # Backup
  backup_retention_period = 7 # Dev: 7 days, Prod: 30 days
  backup_window           = "03:00-04:00"
  maintenance_window      = "mon:04:00-mon:05:00"

  # High Availability
  multi_az = false # Dev: false, Production: true

  # Monitoring
  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]

  # Performance Insights
  performance_insights_enabled = false # Dev: false, Prod: true
}

# Store DB credentials in Secrets Manager
resource "aws_secretsmanager_secret" "db_credentials" {
  name = "${var.project_name}/${var.environment}/db-credentials"

  tags = {
    Name = "${var.project_name}-${var.environment}-db-credentials"
  }
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id

  secret_string = jsonencode({
    username          = var.db_username
    password          = var.db_password
    host              = module.rds.db_instance_endpoint
    port              = module.rds.db_instance_port
    dbname            = module.rds.db_instance_name
    connection_string = "Host=${module.rds.db_instance_endpoint};Port=${module.rds.db_instance_port};Database=${module.rds.db_instance_name};Username=${var.db_username};Password=${var.db_password}"
  })
}