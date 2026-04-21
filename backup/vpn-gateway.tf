# Virtual Network and VPN Gateway for secure database access
# Uncomment when needed for private database access

# Virtual Network
# resource "azurerm_virtual_network" "main" {
#   name                = "database-vnet"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.dev-rg.name
#   address_space       = ["10.0.0.0/16"]
#
#   tags = {
#     Purpose = "Database networking"
#   }
# }

# Subnet for VPN Gateway (must be named 'GatewaySubnet')
# resource "azurerm_subnet" "gateway_subnet" {
#   name                 = "GatewaySubnet"
#   resource_group_name  = azurerm_resource_group.dev-rg.name
#   virtual_network_name = azurerm_virtual_network.main.name
#   address_prefixes     = ["10.0.1.0/24"]
# }

# Subnet for database private endpoints
# resource "azurerm_subnet" "database_subnet" {
#   name                 = "database-subnet"
#   resource_group_name  = azurerm_resource_group.dev-rg.name
#   virtual_network_name = azurerm_virtual_network.main.name
#   address_prefixes     = ["10.0.2.0/24"]
# }

# Public IP for VPN Gateway
# resource "azurerm_public_ip" "vpn_gateway_ip" {
#   name                = "vpn-gateway-ip"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.dev-rg.name
#   allocation_method   = "Dynamic"
#   sku                 = "Basic"
#
#   tags = {
#     Purpose = "VPN Gateway for database access"
#   }
# }

# Virtual Network Gateway
# resource "azurerm_virtual_network_gateway" "vpn" {
#   name                = "database-vpn-gateway"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.dev-rg.name
#   
#   type     = "Vpn"
#   vpn_type = "RouteBased"
#   sku      = "Basic"
#   
#   ip_configuration {
#     name                          = "vnetGatewayConfig"
#     public_ip_address_id          = azurerm_public_ip.vpn_gateway_ip.id
#     private_ip_address_allocation = "Dynamic"
#     subnet_id                     = azurerm_subnet.gateway_subnet.id
#   }
#
#   tags = {
#     Purpose = "Secure database access"
#   }
# }

# Local Network Gateway (for point-to-site VPN)
# resource "azurerm_local_network_gateway" "local" {
#   name                = "local-network-gateway"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.dev-rg.name
#   
#   gateway_address = azurerm_public_ip.vpn_gateway_ip.ip_address
#   address_space   = ["10.0.0.0/16"]
# }

# VPN Connection
# resource "azurerm_virtual_network_gateway_connection" "vpn_connection" {
#   name                = "vpn-connection"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.dev-rg.name
#   
#   type                       = "IPsec"
#   virtual_network_gateway_id = azurerm_virtual_network_gateway.vpn.id
#   local_network_gateway_id   = azurerm_local_network_gateway.local.id
#   
#   shared_key = var.vpn_shared_key
#   
#   tags = {
#     Purpose = "VPN connection for database access"
#   }
# } 