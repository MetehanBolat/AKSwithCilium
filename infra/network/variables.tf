variable "vnet_definitions" {
  description = "Definitions for VNET deployments"
  type = object({
    #sub_name = string
    resource_groups = list(object({
      name     = string
      location = string

      vnets = list(object({
        name         = string
        address_space = string

        subnets = (list(object({
          name = string
          address_space = string
        })))
      }))
    }))
  })
}

variable "tags" {
  default = {}
}
