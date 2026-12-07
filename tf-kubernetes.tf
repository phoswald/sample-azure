# Minimal AKS cluster: one small node, Free control plane tier.
#
# Everything inside the cluster (Traefik for HTTPS, the apps) is deployed with
# kubectl from kubernetes/ (see README).

# The subscription allows no small VM sizes in switzerlandnorth, so the cluster
# runs in another region than its resource group.
variable "aks_region" {
  type    = string
  default = "swedencentral"
}

# Smallest size AKS accepts for a system node pool (2 vCPU, 4 GiB).
variable "aks_node_vm_size" {
  type    = string
  default = "Standard_B2als_v2"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "my-aks-1"
  location            = var.aks_region
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "my-aks-1"
  sku_tier            = "Free"

  default_node_pool {
    name            = "system"
    node_count      = 1
    vm_size         = var.aks_node_vm_size
    os_disk_size_gb = 32 # default is 128
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
  }

  tags = {
    Environment = "Terraform Playground"
  }
}
