# managed grafana
resource "azurerm_dashboard_grafana" "this" {
  resource_group_name = coalesce(
    var.grafana.resource_group_name, var.resource_group_name
  )

  location = coalesce(
    var.grafana.location, var.location
  )

  tags = coalesce(
    var.grafana.tags, var.tags
  )

  name                                   = var.grafana.name
  grafana_major_version                  = var.grafana.grafana_major_version
  api_key_enabled                        = var.grafana.api_key_enabled
  auto_generated_domain_name_label_scope = var.grafana.auto_generated_domain_name_label_scope
  deterministic_outbound_ip_enabled      = var.grafana.deterministic_outbound_ip_enabled
  public_network_access_enabled          = var.grafana.public_network_access_enabled
  sku                                    = var.grafana.sku
  sku_size                               = var.grafana.sku_size
  zone_redundancy_enabled                = var.grafana.zone_redundancy_enabled

  dynamic "azure_monitor_workspace_integrations" {
    for_each = var.grafana.azure_monitor_workspace_integrations

    content {
      resource_id = azure_monitor_workspace_integrations.value.resource_id
    }
  }

  dynamic "identity" {
    for_each = var.grafana.identity != null ? { "this" = var.grafana.identity } : {}

    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "smtp" {
    for_each = var.grafana.smtp != null ? { "this" = var.grafana.smtp } : {}

    content {
      enabled                   = smtp.value.enabled
      host                      = smtp.value.host
      user                      = smtp.value.user
      password                  = smtp.value.password
      start_tls_policy          = smtp.value.start_tls_policy
      from_address              = smtp.value.from_address
      from_name                 = smtp.value.from_name
      verification_skip_enabled = smtp.value.verification_skip_enabled
    }
  }
}

# managed private endpoints
resource "azurerm_dashboard_grafana_managed_private_endpoint" "this" {
  for_each = var.grafana.managed_private_endpoints

  name = coalesce(
    each.value.name, each.key
  )

  location = coalesce(
    each.value.location, azurerm_dashboard_grafana.this.location
  )

  tags = coalesce(
    each.value.tags, var.grafana.tags, var.tags
  )

  grafana_id                   = azurerm_dashboard_grafana.this.id
  private_link_resource_id     = each.value.private_link_resource_id
  group_ids                    = each.value.group_ids
  private_link_resource_region = each.value.private_link_resource_region
  request_message              = each.value.request_message
  private_link_service_url     = each.value.private_link_service_url
}
