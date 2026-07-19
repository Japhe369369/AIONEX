# AIONEX AWS Infrastructure
provider "aws" {
  region = var.aws_region
}

# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "aionex-vpc"
    Environment = var.environment
  }
}

# Subnets
resource "aws_subnet" "public" {
  count = 2
  vpc_id = aws_vpc.main.id
  cidr_block = cidrsubnet(aws_vpc.main.cidr_block, 8, count.index)
  availability_zone = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "aionex-public-subnet-\"
  }
}

# RDS Database
resource "aws_db_instance" "main" {
  identifier = "aionex-db"
  engine = "postgres"
  engine_version = "15"
  instance_class = "db.t3.medium"
  allocated_storage = 100
  storage_encrypted = true
  db_name = "aionex"
  username = var.db_username
  password = var.db_password
  vpc_security_group_ids = [aws_security_group.database.id]
  backup_retention_period = 7
  skip_final_snapshot = true
  tags = {
    Name = "aionex-database"
    Environment = var.environment
  }
}

# EKS Cluster
resource "aws_eks_cluster" "main" {
  name = "aionex-cluster"
  role_arn = aws_iam_role.eks.arn
  vpc_config {
    subnet_ids = aws_subnet.public[*].id
  }
  tags = {
    Environment = var.environment
  }
}

# S3 Bucket for static assets
resource "aws_s3_bucket" "assets" {
  bucket = "aionex-assets-\"
  tags = {
    Name = "aionex-assets"
    Environment = var.environment
  }
}

# CloudFront Distribution
resource "aws_cloudfront_distribution" "main" {
  enabled = true
  aliases = ["aionex.com", "www.aionex.com"]
  
  origin {
    domain_name = aws_s3_bucket.assets.bucket_domain_name
    origin_id = "S3-\"
  }

  default_cache_behavior {
    target_origin_id = "S3-\"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    min_ttl = 0
    default_ttl = 3600
    max_ttl = 86400
  }

  price_class = "PriceClass_100"
  tags = {
    Environment = var.environment
  }
}

# Variables
variable "aws_region" {
  default = "us-east-1"
}

variable "environment" {
  default = "production"
}

variable "db_username" {
  sensitive = true
}

variable "db_password" {
  sensitive = true
}

# Outputs
output "vpc_id" {
  value = aws_vpc.main.id
}

output "database_endpoint" {
  value = aws_db_instance.main.endpoint
}

output "cluster_endpoint" {
  value = aws_eks_cluster.main.endpoint
}
