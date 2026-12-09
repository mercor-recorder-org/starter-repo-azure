# dawn-infra

Infra for the app POC.

## Deploy

Resources are deployed with the ARM templates in `/arm`:

    az deployment group create -g <rg> --template-file arm/main.json

Terraform is being trialled for networking only.

## Owners

Platform team
