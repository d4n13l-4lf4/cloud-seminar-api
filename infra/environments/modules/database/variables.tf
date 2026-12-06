variable "project_name" {
  description = "Project name"
  type = string
}

variable "postgresql_sku" {
  description = "PostgresSQL Flexible Server SKU available in North Central US"
  type = string
  default = "GP_Standard_D2s_v3"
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

variable "allowed_ip" {
  description = "Allowed ip range"
  type = map(string)
  default = {}
}

variable "postgresql_admin_pwd" {
  description = "PostgreSQL administrator password"
  type = string
  sensitive = true
  ephemeral = true
}

variable "virtual_network_id" {
  description = "ID of the VNet"
  type = string
}


variable "azure_subnet_id" {
  description = "Azure Subnet"
  type = string
}