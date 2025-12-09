data "azurerm_kubernetes_service_versions" "current" {
  location = var.location
  include_preview = false  
}

resource "azurerm_kubernetes_cluster" "aks_dev" {
  name                = var.cluster_name
  location            = var.loc_name
  resource_group_name = var.rg_name
  dns_prefix          = "${random_pet.prefix.id}-k8s"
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
            key_data = trimspace(file(var.ssh_public_key))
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
