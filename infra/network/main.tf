resource "azurerm_resource_group" "rg" {
  for_each = local.resource_groups

  name     = each.value.name
  location = each.value.location

  tags = local.tags
}

module "vnet" {
  source = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "0.17.1"
  for_each = local.vnets_by_key

  parent_id = azurerm_resource_group.rg[each.value.resource_group_name].id

  name     = each.key
  location = azurerm_resource_group.rg[each.value.resource_group_name].location
  
  address_space = each.value.address_space
  subnets = each.value.subnets
  
  enable_telemetry = false
}