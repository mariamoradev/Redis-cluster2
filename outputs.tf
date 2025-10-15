
# Outputs del Redis Cluster


output "redis_endpoint" {
  description = "Endpoint del cluster Redis"
  value       = aws_elasticache_cluster.redis_cluster.cache_nodes[0].address
}

output "redis_port" {
  description = "Puerto de conexión de Redis"
  value       = aws_elasticache_cluster.redis_cluster.port
}

output "redis_role_arn" {
  description = "ARN del rol IAM asociado a Redis"
  value       = aws_iam_role.redis_role.arn
}
