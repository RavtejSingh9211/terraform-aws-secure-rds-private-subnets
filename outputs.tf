output "vpc_id" {
  value = aws_vpc.main.id
}

output "rds_endpoint" {
  value = aws_db_instance.mysql_db.endpoint
}

output "database_name" {
  value = aws_db_instance.mysql_db.db_name
}

output "rds_security_group_id" {
  value = aws_security_group.rds_sg.id
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.db_subnet_group.name
}