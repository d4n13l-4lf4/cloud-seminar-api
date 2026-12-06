resource "azurerm_virtual_network" "main" {
  name = "vnet-main"
  address_space = [var.vnet_address_space]
  location = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

resource "azurerm_subnet" "one" {
  name = "snet-one"
  resource_group_name = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes = [var.azurerm_subnet_one_address_prefix]
}

resource "azurerm_subnet" "two" {
  name = "snet-two"
  resource_group_name = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes = [var.azurerm_subnet_two_address_prefix]

  delegation {
    name = "postgresql-flexible-server"

    service_delegation {
      name = "Microsoft.DBforPostgreSQL/flexibleServers"

      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action"
      ]
    }
  }
}