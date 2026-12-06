output "resource_group_name" {
  description = "Azure resource group"
  value = azurerm_resource_group.main.name
}

output "aks_cluster_name" {
  description = "AKS cluster name"
  value = azurerm_kubernetes_cluster.main.name
}

output "aks_fqdn" {
  description = "AKS cluster DNS name"
  value = azurerm_kubernetes_cluster.main.fqdn
}

output "aks_oidc_issuer_url" {
  description = "OIDC issuer URL for future workload identity integration"
  value = azurerm_kubernetes_cluster.main.oidc_issuer_url
}