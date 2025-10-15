
# Redis (ElastiCache)


resource "aws_elasticache_cluster" "redis_cluster" {
  cluster_id = replace(lower("${var.project_name}-${var.env}-redis"), "_", "-")

  engine               = "redis"
  engine_version       = "7.1"
  node_type            = var.redis_node_type
  num_cache_nodes      = var.redis_num_cache_clusters
  parameter_group_name = "default.redis7"
  port                 = 6379

  subnet_group_name  = aws_elasticache_subnet_group.redis_subnet_group.name
  security_group_ids = [aws_security_group.redis_sg.id]

  tags = {
    Name = "${var.project_name}-${var.env}-redis"
  }
}
