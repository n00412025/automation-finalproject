# Remote state in its own resource group and storage account, created once with
# the Azure CLI so terraform destroy never removes it. Access uses Microsoft
# Entra ID (Storage Blob Data Contributor), and Azure blob leases lock the state.
terraform {
  backend "azurerm" {
    resource_group_name  = "2025-TFSTATE-RG"
    storage_account_name = "2025tfstatevvaron"
    container_name       = "tfstate"
    key                  = "automation-2025.terraform.tfstate"
    use_azuread_auth     = true
    use_cli              = true
  }
}
