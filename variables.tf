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
