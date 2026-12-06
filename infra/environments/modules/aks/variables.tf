variable "location" {
  description = "Azure deployment region"
  type = string
  default = "spaincentral"
}

variable "name_prefix" {
  description = "Prefix used for resource naming"
  type = string
}

variable "node_vm_size" {
  description = "AKS system node VM size"
  type = string
  default = "Standard_D4as_v5"
}

variable "node_count" {
  description = "Number of AKS system nodes"
  type = number
  default = 2
}

variable "kubernetes_version" {
  description = "Optional kubernetes version. Null uses Azure default."
  type = string
  default = null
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

variable "virtual_network_id" {
  description = "ID of the VNet"
  type = string
}

variable "azure_subnet_id" {
  description = "Azure Subnet"
  type = string
}

variable "azure_key_vault_id" {
  description = "Azure Key Vault ID for secret mounting"
  type = string
}