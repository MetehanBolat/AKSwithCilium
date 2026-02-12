locals {
  resource_groups = { for rg in var.vnet_definitions.resource_groups : rg.name => rg }

  flattened_vnets = flatten([
    for rg_key, rg_value in local.resource_groups :
    [
      for vnet in rg_value.vnets :
      {
        key                 = vnet.name
        resource_group_name = rg_value.name
        location            = rg_value.location

        subnets = { for subnet in lookup(vnet, "subnets", []) : subnet.name => subnet }
      }
    ]
  ])

  vnets_by_key = { for vnet in local.flattened_vnets : vnet.key => vnet }

  tags = merge(var.tags, {
    module = "network"
    repo = "AKSwithCilium"
  })
  
}