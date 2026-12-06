variable "project_name" {
  description = "Project name"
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