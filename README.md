# Managed Grafana

This terraform module simplifies the creation and management of azure managed grafana instances, providing customizable options for identity, azure monitor workspace integrations, smtp and managed private endpoints, all managed through code.

## Features

Capability to integrate with one or more azure monitor workspaces.

Includes support for managed private endpoints to reach private data sources.

Utilization of terratest for robust validation.

<!-- BEGIN_TF_DOCS -->
## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (~> 1.0)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (~> 5.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (5.15.0)

## Resources

The following resources are used by this module:

- [azurerm_dashboard_grafana.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/dashboard_grafana) (resource)
- [azurerm_dashboard_grafana_managed_private_endpoint.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/dashboard_grafana_managed_private_endpoint) (resource)

## Required Inputs

The following input variables are required:

### <a name="input_grafana"></a> [grafana](#input\_grafana)

Description: contains all managed grafana configuration

Type:

```hcl
object({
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
```

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_location"></a> [location](#input\_location)

Description: default azure region to be used.

Type: `string`

Default: `null`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: default resource group to be used.

Type: `string`

Default: `null`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: tags to be added to the resources

Type: `map(string)`

Default: `{}`

## Outputs

The following outputs are exported:

### <a name="output_grafana"></a> [grafana](#output\_grafana)

Description: managed grafana instance

### <a name="output_managed_private_endpoints"></a> [managed\_private\_endpoints](#output\_managed\_private\_endpoints)

Description: managed private endpoints
<!-- END_TF_DOCS -->

## Goals

For more information, please see our [goals and non-goals](./GOALS.md).

## Testing

For more information, please see our testing [guidelines](./TESTING.md)

## Notes

Using a dedicated module, we've developed a naming convention for resources that's based on specific regular expressions for each type, ensuring correct abbreviations and offering flexibility with multiple prefixes and suffixes.

Full examples detailing all usages, along with integrations with dependency modules, are located in the examples directory.

To update the module's documentation run `make docs`

## Authors

Module is maintained by [these awesome contributors](https://github.com/cloudnationhq/terraform-azure-amg/graphs/contributors).

## Contributors

We welcome contributions from the community! Whether it's reporting a bug, suggesting a new feature, or submitting a pull request, your input is highly valued.

For more information, please see our contribution [guidelines](./CONTRIBUTING.md). <br><br>

<a href="https://github.com/cloudnationhq/terraform-azure-amg/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=cloudnationhq/terraform-azure-amg" />
</a>

## License

MIT Licensed. See [LICENSE](./LICENSE) for full details.

## References

- [Documentation](https://learn.microsoft.com/en-us/azure/managed-grafana/)
- [Rest Api](https://learn.microsoft.com/en-us/rest/api/managed-grafana/)
- [Rest Api Specs](https://github.com/Azure/azure-rest-api-specs/tree/1f449b5a17448f05ce1cd914f8ed75a0b568d130/specification/dashboard)
