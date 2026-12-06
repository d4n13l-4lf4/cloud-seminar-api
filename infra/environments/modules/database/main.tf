resource "azurerm_private_dns_zone" "postgres" {
  name = "${var.project_name}-pg.postgres.database.azure.com"
  resource_group_name = var.resource_group_name
  tags = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "main" {
  name = "${var.project_name}-pg-dns-link"
  resource_group_name = var.resource_group_name
  virtual_network_id = var.virtual_network_id
  private_dns_zone_id = azurerm_private_dns_zone.postgres.id
}

resource "azurerm_postgresql_flexible_server" "main" {
  name = "${var.project_name}-postgres"
  resource_group_name = var.resource_group_name
  location = var.location
  version = "16"

  administrator_login = "pgadmin"
  administrator_password_wo = var.postgresql_admin_pwd
  administrator_password_wo_version = "1"

  sku_name = var.postgresql_sku

  storage_mb = 32768
  storage_tier = "P4"

  backup_retention_days = 7
  geo_redundant_backup_enabled = false
  auto_grow_enabled = false

  delegated_subnet_id = var.azure_subnet_id
  private_dns_zone_id = azurerm_private_dns_zone.postgres.id

  public_network_access_enabled = false
  tags = var.tags
}

/*
resource "azurerm_postgresql_flexible_server_firewall_rule" "admin" {
  name             = "allow-admin-ip"
  server_id        = azurerm_postgresql_flexible_server.main.id
  start_ip_address = var.allowed_ip.start_ip_address
  end_ip_address   = var.allowed_ip.end_ip_address
}
 */
