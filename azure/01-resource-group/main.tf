# The Resource Group is the most fundamental Azure concept: a logical container
# for related resources that share a lifecycle. Deleting the group deletes
# everything inside it — which makes cleanup trivial.
#
# This is the "hello world" of Azure + Terraform.
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}
