module "naming" {
  source  = "cloudnationhq/naming/azure"
  version = "~> 0.32"

  suffix = ["demo", "dev"]
}

module "rg" {
  source  = "cloudnationhq/rg/azure"
  version = "~> 3.0"

  groups = {
    demo = {
      name     = module.naming.resource_group.name_unique
      location = "westeurope"
    }
  }
}

resource "azurerm_monitor_workspace" "this" {
  name                          = "amw-mpe-demo-dev"
  resource_group_name           = module.rg.groups.demo.name
  location                      = module.rg.groups.demo.location
  public_network_access_enabled = false
}

module "grafana" {
  source  = "cloudnationhq/amg/azure"
  version = "~> 1.0"

  grafana = {
    name                  = "amg-mpe-demo-dev"
    resource_group_name   = module.rg.groups.demo.name
    location              = module.rg.groups.demo.location
    grafana_major_version = "12"

    identity = {
      type = "SystemAssigned"
    }

    azure_monitor_workspace_integrations = {
      prometheus = {
        resource_id = azurerm_monitor_workspace.this.id
      }
    }

    managed_private_endpoints = {
      prometheus = {
        private_link_resource_id     = azurerm_monitor_workspace.this.id
        group_ids                    = ["prometheusMetrics"]
        private_link_resource_region = module.rg.groups.demo.location
        request_message              = "grafana to prometheus"
      }
    }
  }
}
