variable "container_name" {
  description = "Name of the storage container"
  type        = string
}

variable "storage_account_id" {
  description = "ID of the storage account"
  type        = string
  default     = null
}

variable "storage_account_name" {
  description = "Name of the storage account (used if storage_account_id is not provided)"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group containing the storage account"
  type        = string
  default     = null
}

variable "container_access_type" {
  description = "Access type for the container"
  type        = string
  default     = "private"
  validation {
    condition     = contains(["private", "blob", "container"], var.container_access_type)
    error_message = "Container access type must be one of: private, blob, container."
  }
} 