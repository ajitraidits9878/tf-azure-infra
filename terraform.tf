terraform {
  cloud {
    organization = "ACME"
    workspaces {
      name = "cw_rvsales_nonprod"
    }
  }
  required_version = ">= 1.5"
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.12.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.4"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.9"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
} 

# terraform {
#   backend "remote" {
#     organization = "ACME"

#     workspaces {
#       name = "cw_rvsales_nonprod_v2"
#     }
#   }

#   required_providers {
#     azurerm = {
#       source  = "hashicorp/azurerm"
#       version = ">= 4.32.0"
#     }
#   }
# }
