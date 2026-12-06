provider "azurerm" {
  features {}
  resource_providers_to_register = [
    "Microsoft.Resources",
    "Microsoft.Network",
    "Microsoft.ContainerService",
    "Microsoft.Compute",
    "Microsoft.Storage",
    "Microsoft.DBforPostgreSQL",
    "Microsoft.KeyVault",
    "Microsoft.ManagedIdentity",
    "Microsoft.Authorization"
  ]
}