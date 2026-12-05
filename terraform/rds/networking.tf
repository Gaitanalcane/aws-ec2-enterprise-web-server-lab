# Retrieve the existing VPC
data "aws_vpc" "enterprise" {
  id = var.vpc_id
}

# First private subnet
resource "aws_subnet" "rds_private_a" {
  vpc_id                  = data.aws_vpc.enterprise.id
  cidr_block              = var.private_subnet_a_cidr
  availability_zone       = var.availability_zone_a
  map_public_ip_on_launch = false

  tags = {
    Name        = "rds-private-subnet-a"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}

# Second private subnet
resource "aws_subnet" "rds_private_b" {
  vpc_id                  = data.aws_vpc.enterprise.id
  cidr_block              = var.private_subnet_b_cidr
  availability_zone       = var.availability_zone_b
  map_public_ip_on_launch = false

  tags = {
    Name        = "rds-private-subnet-b"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}

# Private route table
resource "aws_route_table" "rds_private" {
  vpc_id = data.aws_vpc.enterprise.id

  tags = {
    Name        = "rds-private-route-table"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}

# Associate first private subnet
resource "aws_route_table_association" "rds_private_a" {
  subnet_id      = aws_subnet.rds_private_a.id
  route_table_id = aws_route_table.rds_private.id
}

# Associate second private subnet
resource "aws_route_table_association" "rds_private_b" {
  subnet_id      = aws_subnet.rds_private_b.id
  route_table_id = aws_route_table.rds_private.id
}