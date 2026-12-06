locals {
  location = "northcentralus"
  node_vm_size = "Standard_B2as_v2"
  node_count = 1
  project_name = "cloud-seminar-7839"
  postgresql_sku = "GP_Standard_D2s_v3"
  tags = {
    environment = "prod"
    managed_by = "terraform"
  }
}