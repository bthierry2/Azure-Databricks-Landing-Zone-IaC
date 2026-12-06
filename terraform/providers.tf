provider "azurerm" {
  features {
  }

  resource_providers_to_register = [
    "Microsoft.Network",
    "Microsoft.Databricks",
    "Microsoft.Storage",
    "Microsoft.Compute",
    "Microsoft.ManagedIdentity",
  ]
}
