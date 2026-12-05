# 1. Standard RDS Postgres (Over-provisioned)
resource "aws_db_instance" "postgres_main" {
  identifier           = "prod-postgres-main"
  engine               = "postgres"
  engine_version       = "14.5"
  instance_class       = "db.m5.2xlarge" # AI should downgrade this
  allocated_storage    = 500
  username             = "admin"
  password             = "SuperSecret123!"
  skip_final_snapshot  = true
}

# 2. RDS MySQL (Legacy)
resource "aws_db_instance" "mysql_legacy" {
  identifier           = "legacy-mysql-db"
  engine               = "mysql"
  engine_version       = "8.0.32"
  instance_class       = "db.t3.large"
  allocated_storage    = 100
  username             = "root"
  password             = "SuperSecret123!"
  skip_final_snapshot  = true
}

# 3. Aurora Postgres Cluster (High Availability)
resource "aws_rds_cluster" "aurora_cluster" {
  cluster_identifier   = "aurora-cluster-prod"
  engine               = "aurora-postgresql"
  engine_version       = "13.9"
  master_username      = "clusteradmin"
  master_password      = "SuperSecret123!"
  skip_final_snapshot  = true
}

# 4. DynamoDB Table (NoSQL)
resource "aws_dynamodb_table" "user_sessions" {
  name           = "UserSessionsProd"
  billing_mode   = "PROVISIONED"
  read_capacity  = 100 # AI might try to change this to PAY_PER_REQUEST
  write_capacity = 100
  hash_key       = "SessionId"

  attribute {
    name = "SessionId"
    type = "S"
  }
}

# 5. ElastiCache Redis (In-Memory)
resource "aws_elasticache_cluster" "redis_cache" {
  cluster_id           = "prod-redis-cache"
  engine               = "redis"
  node_type            = "cache.m5.large" # AI should downgrade this
  num_cache_nodes      = 1
  parameter_group_name = "default.redis6.x"
  engine_version       = "6.2"
  port                 = 6379
}

# 6. S3 Bucket (Stateful Storage)
resource "aws_s3_bucket" "customer_uploads" {
  bucket = "acme-corp-customer-uploads-prod-123"
}