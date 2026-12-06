resource "azurerm_user_assigned_identity" "aks" {
  name = "${var.name_prefix}-aks-identity"
  location = var.location
  resource_group_name = var.resource_group_name
  tags = var.tags
}

resource "azurerm_user_assigned_identity" "api" {
  name = "${var.name_prefix}-api-identity"
  location = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

resource "azurerm_federated_identity_credential" "api" {
  name = "${var.name_prefix}-api-federation"
  user_assigned_identity_id = azurerm_user_assigned_identity.api.id

  issuer = azurerm_kubernetes_cluster.main.oidc_issuer_url
  subject = "system:serviceaccount:default:api-sa"
  audience = [
    "api://AzureADTokenExchange"
  ]
}

resource "azurerm_role_assignment" "api_keyvault_reader" {
  scope = var.azure_key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id = azurerm_user_assigned_identity.api.principal_id

  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "aks_network_contributor" {
  scope = var.azure_subnet_id
  role_definition_name = "Network Contributor"
  principal_id = azurerm_user_assigned_identity.aks.principal_id

  skip_service_principal_aad_check = true
}

resource "azurerm_kubernetes_cluster" "main" {
  name = "${var.name_prefix}-aks"
  location = var.location
  resource_group_name = var.resource_group_name

  dns_prefix = "${var.name_prefix}-dns"
  sku_tier = "Free"

  kubernetes_version = var.kubernetes_version

  identity {
    type = "UserAssigned"
    identity_ids = [
      azurerm_user_assigned_identity.aks.id
    ]
  }

  default_node_pool {
    name = "system"
    vm_size = var.node_vm_size
    node_count = var.node_count
    type = "VirtualMachineScaleSets"
    os_sku = "Ubuntu"
    vnet_subnet_id = var.azure_subnet_id
    os_disk_size_gb = 64
    max_pods = 30
    temporary_name_for_rotation = "sysrotate"

    upgrade_settings {
      max_surge = "10%"
      drain_timeout_in_minutes = 0
      node_soak_duration_in_minutes = 0
    }
  }

  node_provisioning_profile {
    mode = "Manual"
  }

  network_profile {
    network_plugin = "azure"
    network_plugin_mode = "overlay"
    pod_cidr = "10.244.0.0/16"
    service_cidr = "10.1.0.0/16"
    dns_service_ip = "10.1.0.10"
    load_balancer_sku = "standard"
    outbound_type = "loadBalancer"
  }
  role_based_access_control_enabled = true
  oidc_issuer_enabled = true
  workload_identity_enabled = true

  key_vault_secrets_provider {
    secret_rotation_enabled = true
    secret_rotation_interval = "2m"
  }

  tags = var.tags

  depends_on = [
    azurerm_role_assignment.aks_network_contributor
  ]
}