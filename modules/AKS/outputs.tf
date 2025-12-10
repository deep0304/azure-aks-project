output "config" {
    value = azurerm_kubernetes_cluster.aks_dev.kube_config_raw
  
}