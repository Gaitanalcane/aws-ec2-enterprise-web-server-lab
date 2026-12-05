# Retrieve the existing EC2 security group
data "aws_security_group" "ec2" {
  id     = var.ec2_security_group_id
  vpc_id = var.vpc_id
}

# RDS PostgreSQL security group
resource "aws_security_group" "rds_postgres" {
  name        = "aws-rds-postgres-private-sg"
  description = "Allow PostgreSQL access only from the EC2 security group"
  vpc_id      = data.aws_vpc.enterprise.id

  ingress {
    description     = "PostgreSQL access from EC2"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [data.aws_security_group.ec2.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "aws-rds-postgres-private-sg"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}