variable "subscription_id" {
  type        = string
  description = "Approved Azure sandbox subscription UUID. Supply externally."
  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.subscription_id))
    error_message = "Supply a valid sandbox subscription UUID."
  }
}

variable "name" {
  type        = string
  description = "Network name prefix."
  default     = "portfolio-ci-dev"
  validation {
    condition     = can(regex("^[a-z0-9-]{3,30}$", var.name))
    error_message = "Use 3-30 lowercase letters, digits or hyphens."
  }
}

variable "location" {
  type        = string
  description = "Approved Azure sandbox region."
  default     = "westeurope"
}

variable "vnet_cidr" {
  type        = string
  description = "Private IPv4 network /16 through /20."
  default     = "10.0.0.0/16"
}
