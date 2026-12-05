output "rds_db_identifier" {
  description = "RDS PostgreSQL database identifier"
  value       = aws_db_instance.postgres.identifier
}

output "rds_endpoint" {
  description = "RDS PostgreSQL connection endpoint"
  value       = aws_db_instance.postgres.endpoint
}

output "rds_port" {
  description = "PostgreSQL database port"
  value       = aws_db_instance.postgres.port
}

output "rds_subnet_group" {
  description = "RDS DB subnet group"
  value       = aws_db_subnet_group.postgres.name
}

output "rds_security_group_id" {
  description = "RDS security group ID"
  value       = aws_security_group.rds_postgres.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs for RDS"
  value = [
    aws_subnet.rds_private_a.id,
    aws_subnet.rds_private_b.id
  ]
}
