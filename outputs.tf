output "grafana" {
  description = "managed grafana instance"
  value       = azurerm_dashboard_grafana.this
}

output "managed_private_endpoints" {
  description = "managed private endpoints"
  value       = azurerm_dashboard_grafana_managed_private_endpoint.this
}
