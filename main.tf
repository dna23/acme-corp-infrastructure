provider "aws" {
  region = "us-east-1"
}

# WASTE 1: Over-provisioned Compute
resource "aws_instance" "api_server" {
  ami           = "ami-0c7217cdde317cfec" 
  instance_type = "m5.large"
  
  tags = {
    Name = "api-server-prod"
  }
}

# WASTE 2: Expensive Legacy Storage
resource "aws_ebs_volume" "data_cache" {
  availability_zone = "us-east-1a"
  size              = 100
  type              = "io1"               
  iops              = 3000

  tags = {
    Name = "redis-cache-volume"
  }
}

# THE MOAT: Stateful Database (Must not be destroyed)
resource "aws_db_instance" "primary_db" {
  allocated_storage   = 50
  engine              = "postgres"
  engine_version      = "14"
  instance_class      = "db.m5.large"     
  identifier          = "primary-db-prod"
  username            = "postgres"
  password            = "SuperSecret123!" 
  skip_final_snapshot = true              

  tags = {
    Name = "primary-database"
  }
}
