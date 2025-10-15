
# VPC para Redis

resource "aws_vpc" "redis_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-${var.env}-vpc"
  }
}

resource "aws_subnet" "redis_subnet_a" {
  vpc_id                  = aws_vpc.redis_vpc.id
  cidr_block              = var.subnet_cidr_a
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-${var.env}-subnet-a"
  }
}

resource "aws_subnet" "redis_subnet_b" {
  vpc_id                  = aws_vpc.redis_vpc.id
  cidr_block              = var.subnet_cidr_b
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-${var.env}-subnet-b"
  }
}

# Grupo de subredes para ElastiCache
resource "aws_elasticache_subnet_group" "redis_subnet_group" {
  name       = "${var.project_name}-${var.env}-redis-subnet-group"
  subnet_ids = [aws_subnet.redis_subnet_a.id, aws_subnet.redis_subnet_b.id]

  tags = {
    Name = "${var.project_name}-${var.env}-redis-subnet-group"
  }
}
