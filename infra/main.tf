module "network" {
  source = "./network"

  tags = { testTagLabel = "testTagValue" }
  vnet_definitions = {
    resource_groups = [{
      name = "rg-networks-swc"
      location = "swedencentral"
      vnets = [{
        name = "vnet-aksnetwork-swc"
        address_space = "172.16.0.0/16"
        subnets = [
          {
            name = "subnet01"
            address_space = "172.16.0.0/24"
          },
          {}
        ]
      }]
    }]
  }
}