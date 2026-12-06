resource "azurerm_resource_group" "main" {
  name = "${local.project_name}-rg"
  location = local.location

  tags = local.tags
}

module "networking" {
  providers = {
    azurerm = azurerm
  }

  source = "../modules/networking"
  location = local.location
  resource_group_name = azurerm_resource_group.main.name
  vnet_address_space = "10.0.0.0/16"
  azurerm_subnet_one_address_prefix = "10.0.1.0/24"
  azurerm_subnet_two_address_prefix = "10.0.2.0/24"

  tags = local.tags
}

module "kv" {
  providers = {
    azurerm = azurerm
  }
  source = "../modules/keyvault"
  project_name = local.project_name
  resource_group_name = azurerm_resource_group.main.name
  location = local.location
  tags = local.tags
}

module "aks" {
  providers = {
    azurerm = azurerm
  }
  source = "../modules/aks"
  name_prefix = local.project_name
  location = local.location
  node_vm_size = local.node_vm_size
  node_count = local.node_count
  kubernetes_version = null
  resource_group_name = azurerm_resource_group.main.name
  virtual_network_id = module.networking.azure_virtual_network_id
  azure_subnet_id = module.networking.azure_subnet_one_id
  azure_key_vault_id = module.kv.azure_key_vault_id

  tags = local.tags
}

module "postgresql" {
  providers = {
    azurerm = azurerm
  }
  source = "../modules/database"
  project_name = local.project_name
  location = local.location
  postgresql_sku = local.postgresql_sku
  resource_group_name = azurerm_resource_group.main.name
  /*
  allowed_ip = {
    start_ip_address = var.public_ip
    end_ip_address = var.public_ip
  }
  */
  postgresql_admin_pwd = var.postgresql_admin_pwd
  virtual_network_id = module.networking.azure_virtual_network_id
  azure_subnet_id = module.networking.azure_subnet_two_id

  tags = local.tags
}