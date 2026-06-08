resource "random_password" "db_password" {
  length  = 16
  special = false
}

resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "secure-rds-subnet-group"
  subnet_ids = [aws_subnet.private_1.id, aws_subnet.private_2.id]

  tags = {
    Name = "secure-rds-subnet-group"
  }
}

resource "aws_db_instance" "mysql_db" {
  identifier             = "secure-mysql-db"
  allocated_storage      = 20
  db_name                = "appdb"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = random_password.db_password.result
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  skip_final_snapshot = true
  deletion_protection = false
  multi_az            = false

  backup_retention_period = 1
  storage_encrypted       = true

  tags = {
    Name        = "secure-private-mysql-db"
    Environment = "Lab"
  }
}