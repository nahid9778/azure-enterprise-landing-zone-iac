terraform {
  required_version = ">= 1.8.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

variable "environment" { type = string }
variable "location" {
  type    = string
  default = "eastus2"
}

resource "azurerm_resource_group" "lz" {
  name     = "rg-lz-${var.environment}"
  location = var.location
  tags = { environment = var.environment, managed-by = "terraform" }
}
