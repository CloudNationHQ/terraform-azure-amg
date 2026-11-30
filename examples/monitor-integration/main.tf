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

data "azurerm_client_config" "current" {}

resource "azurerm_monitor_workspace" "this" {
  name                = "amw-mi-demo-dev"
  resource_group_name = module.rg.groups.demo.name
  location            = module.rg.groups.demo.location
}

module "grafana" {
  source  = "cloudnationhq/amg/azure"
  version = "~> 1.0"

  grafana = {
    name                  = "amg-mi-demo-dev"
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
  }
}

module "rbac" {
  source  = "cloudnationhq/rbac/azure"
  version = "~> 4.0"

  role_assignments = {
    grafana_identity = {
      object_id = module.grafana.grafana.identity[0].principal_id
      type      = "ServicePrincipal"
      roles = {
        "Monitoring Data Reader" = {
          scopes = {
            amw = { id = azurerm_monitor_workspace.this.id }
          }
        }
      }
    }
    grafana_admin = {
      object_id = data.azurerm_client_config.current.object_id
      type      = "User"
      roles = {
        "Grafana Admin" = {
          scopes = {
            amg = { id = module.grafana.grafana.id }
          }
        }
      }
    }
  }
}
