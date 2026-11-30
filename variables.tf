variable "grafana" {
  description = "contains all managed grafana configuration"
  type = object({
    name                                   = string
    resource_group_name                    = optional(string)
    location                               = optional(string)
    grafana_major_version                  = string
    api_key_enabled                        = optional(bool)
    auto_generated_domain_name_label_scope = optional(string)
    deterministic_outbound_ip_enabled      = optional(bool)
    public_network_access_enabled          = optional(bool)
    sku                                    = optional(string)
    sku_size                               = optional(string)
    zone_redundancy_enabled                = optional(bool)
    tags                                   = optional(map(string))
    azure_monitor_workspace_integrations = optional(map(object({
      resource_id = string
    })), {})
    identity = optional(object({
      type         = string
      identity_ids = optional(list(string))
    }))
    smtp = optional(object({
      enabled                   = optional(bool)
      host                      = string
      user                      = string
      password                  = string
      start_tls_policy          = string
      from_address              = string
      from_name                 = optional(string)
      verification_skip_enabled = optional(bool)
    }))
    managed_private_endpoints = optional(map(object({
      name                         = optional(string)
      location                     = optional(string)
      private_link_resource_id     = string
      group_ids                    = optional(list(string))
      private_link_resource_region = optional(string)
      request_message              = optional(string)
      private_link_service_url     = optional(string)
      tags                         = optional(map(string))
    })), {})
  })

  validation {
    condition     = lookup(var.grafana, "location", null) != null || var.location != null
    error_message = "location must be set on var.grafana.location or on the module-level var.location."
  }

  validation {
    condition     = lookup(var.grafana, "resource_group_name", null) != null || var.resource_group_name != null
    error_message = "resource_group_name must be set on var.grafana.resource_group_name or on the module-level var.resource_group_name."
  }

  validation {
    condition     = contains(["12", "13"], var.grafana.grafana_major_version)
    error_message = "grafana_major_version must be 12 or 13."
  }

  validation {
    condition     = var.grafana.sku == null || var.grafana.sku == "Standard"
    error_message = "sku must be Standard."
  }

  validation {
    condition     = var.grafana.sku_size == null || contains(["X1", "X2"], var.grafana.sku_size)
    error_message = "sku_size must be X1 or X2."
  }

  validation {
    condition     = var.grafana.identity == null || contains(["SystemAssigned", "UserAssigned"], var.grafana.identity.type)
    error_message = "identity.type must be SystemAssigned or UserAssigned."
  }

  validation {
    condition     = var.grafana.smtp == null || contains(["OpportunisticStartTLS", "NoStartTLS", "MandatoryStartTLS"], var.grafana.smtp.start_tls_policy)
    error_message = "smtp.start_tls_policy must be OpportunisticStartTLS, NoStartTLS or MandatoryStartTLS."
  }
}

variable "location" {
  description = "default azure region to be used."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "default resource group to be used."
  type        = string
  default     = null
}

variable "tags" {
  description = "tags to be added to the resources"
  type        = map(string)
  default     = {}
}
