
# __generated__ by Terraform
resource "azurerm_virtual_network" "main" {
  address_space                  = ["10.20.0.0/16"]
  bgp_community                  = null
  dns_servers                    = []
  edge_zone                      = null
  //  flow_timeout_in_minutes        = 0
  location                       = "canadacentral"
  name                           = "vnet-app-384c5"
  private_endpoint_vnet_policies = "Disabled"
  resource_group_name            = "rg-dawn-legacy-384c5"
  # subnet = [{
  #   address_prefixes                              = ["10.20.1.0/24"]
  #   default_outbound_access_enabled               = false
  #   delegation                                    = []
  #   id                                            = "/subscriptions/33d081c3-5a83-4c07-aefb-33500e38434a/resourceGroups/rg-dawn-legacy-384c5/providers/Microsoft.Network/virtualNetworks/vnet-app-384c5/subnets/snet-app"
  #   name                                          = "snet-app"
  #   private_endpoint_network_policies             = "Disabled"
  #   private_link_service_network_policies_enabled = true
  #   route_table_id                                = ""
  #   security_group                                = ""
  #   service_endpoint_policy_ids                   = []
  #   service_endpoints                             = ["Microsoft.KeyVault", "Microsoft.Storage"]
  # }]
  tags = {
    createdBy = "portal"
    env       = "dev"
    owner     = "platform"
  }
}