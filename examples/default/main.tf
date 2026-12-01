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

module "grafana" {
  source  = "cloudnationhq/amg/azure"
  version = "~> 1.0"

  grafana = {
    name                  = "amg-demo-dev"
    resource_group_name   = module.rg.groups.demo.name
    location              = module.rg.groups.demo.location
    grafana_major_version = "12"

    identity = {
      type = "SystemAssigned"
    }
  }
}
