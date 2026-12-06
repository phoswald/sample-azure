
# Static website served by nginx on Azure Container Apps.
# The image is built and pushed by CI (see container-app-nginx/ and .forgejo/).
# It is public, so the app pulls it without registry credentials.

# Tag pushed by CI (YYYYMMDD-hhmm, UTC). Override to deploy a newer build:
#   terraform apply -var container_app_nginx_image_tag=YYYYMMDD-hhmm
variable "container_app_nginx_image_tag" {
  type    = string
  default = "20261206-2328"
}

resource "azurerm_container_app_environment" "env" {
  name                = "my-cae-1"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg.name

  tags = {
    Environment = "Terraform Playground"
  }
}

resource "azurerm_container_app" "container_app_nginx" {
  name                         = "container-app-nginx"
  container_app_environment_id = azurerm_container_app_environment.env.id
  resource_group_name          = azurerm_resource_group.rg.name
  revision_mode                = "Single"

  template {
    # Scale to zero when idle to keep the cost down.
    min_replicas = 0
    max_replicas = 1

    container {
      name   = "container-app-nginx"
      image  = "code.phoswald.ch/philip/sample-azure-container-app-nginx:${var.container_app_nginx_image_tag}"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }

  ingress {
    external_enabled = true
    target_port      = 8080 # nginx-unprivileged listens on 8080

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  tags = {
    Environment = "Terraform Playground"
  }
}

output "container_app_nginx_url" {
  value = "https://${azurerm_container_app.container_app_nginx.ingress[0].fqdn}"
}
