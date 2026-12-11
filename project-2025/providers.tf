terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "azurerm" {
  features {}
  # Read from a local file so the subscription ID stays out of the public repo.
  subscription_id = trimspace(file(pathexpand("~/.ccgc5502/subscription_id")))
}
