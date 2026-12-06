variable "vnet_address_space" {
  description = "VNet Address Space"
  type = string
}

variable "location" {
  description = "Azure deployment region"
  type = string
  default = "spaincentral"
}

variable "tags" {
  description = "Resource tags"
  type = map(string)
  default = {
    managed_by = "terraform"
  }
}

variable "resource_group_name" {
  description = "Azure resource group name"
  type = string
}

variable "azurerm_subnet_one_address_prefix" {
  description = "Azure Subnet 1 Address Prefix"
  type = string
}

variable "azurerm_subnet_two_address_prefix" {
  description = "Azure Subnet 2 Address Prefix"
  type = string
}