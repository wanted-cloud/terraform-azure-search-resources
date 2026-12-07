terraform {
  required_version = ">= 1.9"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.7.0"
    }
    restapi = {
      source  = "mastercard/restapi"
      version = "2.0.1"
    }
  }
}