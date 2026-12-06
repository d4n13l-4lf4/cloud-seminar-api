output "postgresql_fdqn" {
  description = "PostgreSQL server hostname"
  value = azurerm_postgresql_flexible_server.main.fqdn
}

output "postgresql_database_port" {
  value = 5432
}