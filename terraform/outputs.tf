output "cluster_name" {
  value = aws_eks_cluster.chatbot_cluster.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.chatbot_cluster.endpoint
}

output "cluster_region" {
  value = var.aws_region
}
