variable "private_endpoints" {
  description = "Map of private endpoints to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_id           = string
    private_service_connection = object({
      name                           = string
      resource_id                    = string
      subresource_names             = list(string)
      is_manual_connection           = bool
    })
    private_dns_zone_ids   = optional(list(string))
    dns_zone_group_name    = optional(string, "default")
  }))
  default = {}
}

variable "private_dns_zones" {
  description = "Map of private DNS zones to create"
  type = map(object({
    name                = string
    resource_group_name = string
  }))
  default = {}
}

variable "dns_zone_vnet_links" {
  description = "Map of DNS zone virtual network links to create"
  type = map(object({
    name                  = string
    resource_group_name   = string
    private_dns_zone_name = string
    virtual_network_id    = string
    registration_enabled  = optional(bool, false)
  }))
  default = {}
}

variable "network_security_groups" {
  description = "Map of network security groups to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    security_rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
  default = {}
}

variable "firewall_rules" {
  description = "Map of firewall rules configurations for different services"
  type = map(object({
    service_type = string # postgresql, mysql, sql, storage
    rules = map(object({
      name             = string
      start_ip_address = string
      end_ip_address   = string
    }))
  }))
  default = {}
}

# ===================================================
# Advanced Networking Configuration
# ===================================================

variable "enable_network_watcher" {
  description = "Enable Network Watcher for network monitoring"
  type        = bool
  default     = false
}

variable "enable_flow_logs" {
  description = "Enable flow logs for network traffic monitoring"
  type        = bool
  default     = false
}

variable "enable_ddos_protection" {
  description = "Enable DDoS protection for virtual networks"
  type        = bool
  default     = false
}

variable "enable_network_security_groups" {
  description = "Enable network security groups"
  type        = bool
  default     = true
}

# ===================================================
# Monitoring Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for networking resources"
  type        = bool
  default     = true
}

variable "monitoring_action_group_ids" {
  description = "List of action group IDs for monitoring alerts"
  type        = list(string)
  default     = []
}

# ===================================================
# Governance Tags
# ===================================================

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "entity" {
  description = "Entity tag value"
  type        = string
}

variable "department" {
  description = "Department tag value"
  type        = string
} 

variable "audience" {
  description = "Audience tag value"
  type        = string
}

variable "environment" {
  description = "Environment tag value"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact tag value"
  type        = string
}

variable "business_contact" {
  description = "Business contact tag value"
  type        = string
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
}