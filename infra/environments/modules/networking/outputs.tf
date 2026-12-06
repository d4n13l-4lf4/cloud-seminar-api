output "azure_virtual_network_id" {
  value = azurerm_virtual_network.main.id
  description = "Azure Virtual Network ID"
}

output "azure_subnet_one_id" {
  value = azurerm_subnet.one.id
  description = "Azure Subnet One ID"
}

output "azure_subnet_two_id" {
  value = azurerm_subnet.two.id
  description = "Azure Subnet Two ID"
}