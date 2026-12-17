resource "aws_db_instance" "orders" {
  identifier              = "larkfield-orders"
  engine                  = "postgres"
  engine_version          = "16.4"
  instance_class          = "db.t4g.medium"
  allocated_storage       = 50
  db_name                 = "orders"
  username                = "larkfield_admin"
  manage_master_user_password = true
  backup_retention_period = 7
  deletion_protection     = true
  skip_final_snapshot     = false
}
