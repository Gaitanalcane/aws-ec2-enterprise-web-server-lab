
variable "vpc_id" {
  description = "ID of the existing enterprise VPC"
  type        = string
}

variable "ec2_security_group_id" {
  description = "Existing EC2 security group allowed to access PostgreSQL"
  type        = string
}

variable "private_subnet_a_cidr" {
  description = "CIDR block for the first private subnet"
  type        = string
  default     = "10.20.10.0/24"
}

variable "private_subnet_b_cidr" {
  description = "CIDR block for the second private subnet"
  type        = string
  default     = "10.20.20.0/24"
}

variable "availability_zone_a" {
  description = "Availability Zone for the first private subnet"
  type        = string
  default     = "us-east-1a"
}

variable "availability_zone_b" {
  description = "Availability Zone for the second private subnet"
  type        = string
  default     = "us-east-1b"
}
