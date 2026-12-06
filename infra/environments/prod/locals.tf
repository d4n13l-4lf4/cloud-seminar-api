locals {
  location = "northcentralus"
  node_vm_size = "Standard_D4as_v5"
  project_name = "cloud-seminar-7839"
  postgresql_sku = "GP_Standard_D2s_v3"
  tags = {
    environment = "prod"
    managed_by = "terraform"
  }
}