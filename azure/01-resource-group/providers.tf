# The azurerm provider. Authenticate first with `az login`.
#
# In provider v4 the subscription must be known. We read it from the
# `subscription_id` variable, which itself defaults to the ARM_SUBSCRIPTION_ID
# environment variable if you set one (see variables.tf). The `features {}`
# block is required, even when empty.
provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
