# Azure App Service — a PaaS web host. You bring code; Azure manages the OS,
# runtime patching, load balancing and scaling. Contrast this with the VM
# example (03) where all of that is YOUR job.
#
# Defaults to the F1 (Free) plan, so this example costs nothing to run.

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# The web app name becomes part of <name>.azurewebsites.net, which is global,
# so we add a random suffix to avoid collisions.
resource "random_string" "suffix" {
  length  = 5
  lower   = true
  upper   = false
  numeric = true
  special = false
}

# The App Service Plan defines the compute (SKU) your apps run on.
# F1 = Free, B1 = Basic (paid, supports custom containers & always-on).
resource "azurerm_service_plan" "main" {
  name                = "asp-demo"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}

# The web app itself, running a built-in Python runtime. With no code deployed
# it serves Azure's default landing page — enough to prove the platform works.
resource "azurerm_linux_web_app" "main" {
  name                = "app-tfdemo-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_service_plan.main.location
  service_plan_id     = azurerm_service_plan.main.id
  tags                = var.tags

  site_config {
    # The Free (F1) tier does NOT allow always_on; must be false.
    always_on = var.sku_name == "F1" ? false : true

    application_stack {
      python_version = "3.12"
    }

    # To run a CUSTOM DOCKER CONTAINER instead, switch sku_name to "B1" (paid)
    # and replace the application_stack above with:
    #
    # application_stack {
    #   docker_image_name   = "nginxdemos/hello:latest"
    #   docker_registry_url = "https://index.docker.io"
    # }
  }
}
