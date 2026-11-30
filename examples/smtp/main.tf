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

resource "random_password" "smtp" {
  length = 24
}

module "grafana" {
  source  = "cloudnationhq/amg/azure"
  version = "~> 1.0"

  grafana = {
    name                  = "amg-smtp-demo-dev"
    resource_group_name   = module.rg.groups.demo.name
    location              = module.rg.groups.demo.location
    grafana_major_version = "12"

    identity = {
      type = "SystemAssigned"
    }

    smtp = {
      enabled          = true
      host             = "smtp.example.com:587"
      user             = "grafana"
      password         = random_password.smtp.result
      start_tls_policy = "MandatoryStartTLS"
      from_address     = "grafana@example.com"
    }
  }
}
