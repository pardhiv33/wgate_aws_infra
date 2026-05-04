resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = "wgate-redis"

  node_type = "cache.t4g.small"

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  num_node_groups         = 1
  replicas_per_node_group = 1
}