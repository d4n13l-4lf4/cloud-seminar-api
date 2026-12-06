locals {
  location = "northcentralus"
  node_vm_size = "Standard_D2as_v5"
  node_count = 1
  project_name = "cloud-seminar-7839"
  postgresql_sku = "GP_Standard_D2s_v3"
  tags = {
    environment = "prod"
    managed_by = "terraform"
  }
}