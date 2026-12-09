variable "location" {
  type    = string
  default = "eastus"   # POC was moved to canadacentral, not sure if anything still uses this
}

variable "env" {
  default = "dev"
}

variable "storage_account_name" {
  type    = string
  default = "stdawnpoc01"   # old account, deleted?
}

variable "tags" {
  type = map(string)
  default = {
    owner = "platform"
  }
}
