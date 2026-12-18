resource "azurerm_resource_group" "rg_01" {
  name     = "rg-quiroz-dev-eastus-01"
  location = "West US 2"
  tags = {
    Project = "monitoring"
  }

}

resource "azurerm_kubernetes_cluster" "aks_01" {
  name                = "aks-quiroz-dev-eastus-01"
  location            = azurerm_resource_group.rg_01.location
  resource_group_name = azurerm_resource_group.rg_01.name
  dns_prefix          = "aksdns"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_D2ps_v6"
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "Development"
  }
}

output "client_certificate" {
  value     = azurerm_kubernetes_cluster.aks_01.kube_config[0].client_certificate
  sensitive = true
}

output "kube_config" {
  value = azurerm_kubernetes_cluster.aks_01.kube_config_raw

  sensitive = true
}