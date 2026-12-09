# Most of this env was clicked together in the portal during the POC.
# Only the NSG made it into TF so far.  TODO: bring the rest in (vnet, storage, kv)

data "azurerm_resource_group" "rg" {
  name = "__RG_NAME__"
}

resource "azurerm_network_security_group" "app_nsg" {
  name = "nsg-app"
  location = "canadacentral"
  resource_group_name = data.azurerm_resource_group.rg.name

  security_rule {
    name                       = "allow-https"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    env   = "dev"
    owner = "platform"
  }
}
