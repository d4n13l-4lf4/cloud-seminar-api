variable "public_ip" {
  type = string
  description = "Public IP"
  sensitive = true
}

variable "postgresql_admin_pwd" {
  description = "PostgreSQL administrator password"
  type = string
  sensitive = true
  ephemeral = true
}