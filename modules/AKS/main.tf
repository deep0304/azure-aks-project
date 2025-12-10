data "azurerm_kubernetes_service_versions" "current" {
  location =  "East Asia"
  include_preview = false  
}

resource "azurerm_kubernetes_cluster" "aks_dev" {
  name                = var.cluster_name
  location            = var.loc_name
  resource_group_name = var.rg_name
  dns_prefix          = "aks-dev-k8s"
  kubernetes_version  = data.azurerm_kubernetes_service_versions.current.latest_version
  node_resource_group = "${var.rg_name}-nodes"

  default_node_pool {
    name            = var.node_pool_name
    node_count      = 2
    vm_size         = "Standard_D2_v4"
    os_disk_size_gb = 30
  }

  service_principal {
    client_id     = var.client_id
    client_secret = var.client_secret
  }


    linux_profile {
        admin_username = "ubuntu"
        ssh_key {
            key_data = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC13Mhh3U+ZqHeVV/B853HbKwNThTxTErOfAlTU1ut3V91PDOtlnU7RGMAZ3atqSrUnY70j9QtSSfAnRZz2EIa7OCI8EJ6D0ddUiuR9r18cSD/igyP04Jke9ym5F5usdWBEhFDgCd5YVOeA4KakKGy/k6JrKMHNcU6/Ndo5AqPA3MTKsMFw5XfRKkl2UNMnWiz8ocdh9doDSXYcEJu3zTbDE1c3PaffbRSeb4/+1Lyu6yGrhjKQ4IHw8cQtfhLkYR5hm9ztpMdRRYBp93p45oXxBUkA142TKQTvll8mkFSbotkXcoIC3+WlctKFpMcxO/8dMQhdw4aO/XbiQMDkl8Tr"
        }
    }

    network_profile {
      network_plugin = "azure"
      load_balancer_sku = "standard"
  }
  role_based_access_control_enabled = true

  tags = {
    environment = "dev"
  }
}
