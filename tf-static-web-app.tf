
# Static website hosted on Azure Static Web Apps (Free tier).
# Terraform creates the host; the content in ./static-web-app is uploaded separately
# with the SWA CLI (see README).

resource "azurerm_static_web_app" "site" {
  name                = "my-swa-1"
  resource_group_name = azurerm_resource_group.rg.name

  # Static Web Apps is not offered in Switzerland North, and West Europe is
  # closed to new customers on this subscription. This only sets where the
  # resource's metadata lives; the content is served from a global edge.
  location = "eastus2"

  sku_tier = "Free"
  sku_size = "Free"

  tags = {
    Environment = "Terraform Playground"
  }
}

output "static_web_app_url" {
  value = "https://${azurerm_static_web_app.site.default_host_name}"
}

output "static_web_app_deployment_token" {
  value     = azurerm_static_web_app.site.api_key
  sensitive = true
}
