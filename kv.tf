# __generated__ by Terraform
resource "azurerm_key_vault" "main" {
  access_policy = [
    /*   {
       application_id          = ""
       certificate_permissions = ["all"]
       key_permissions         = ["all"]
       object_id               = "386ce4d5-eb32-4ce6-a6c3-992c209e4d24"
       secret_permissions      = ["all"]
       storage_permissions     = ["all"]
       tenant_id               = "818d4476-752a-4403-ae4f-9211bfd661f4"
     }*/
  ]
  enabled_for_deployment          = false
  enabled_for_disk_encryption     = false
  enabled_for_template_deployment = false
  location                        = "canadacentral"
  name                            = "kv-dawn-384c5"
  public_network_access_enabled   = true
  purge_protection_enabled        = false
  rbac_authorization_enabled      = false
  resource_group_name             = "rg-dawn-legacy-384c5"
  sku_name                        = "standard"
  soft_delete_retention_days      = 7
  tags = {
    createdBy = "portal"
    env       = "dev"
    owner     = "platform"
  }
  tenant_id = "818d4476-752a-4403-ae4f-9211bfd661f4"
  network_acls {
    bypass                     = "AzureServices"
    default_action             = "Allow"
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }
  lifecycle{
    ignore_changes = [access_policy]
  }
}