variable "name" {
  type        = string
  description = "Virtual network name."
}

variable "location" {
  type        = string
  description = "Resource group location."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group provided by root module."
}

variable "address_space" {
  type        = string
  description = "RFC1918 IPv4 VNet CIDR, /16 through /20."
  validation {
    condition = try(
      can(cidrnetmask(var.address_space)) &&
      can(cidrsubnet(var.address_space, 8, 1)) &&
      tonumber(split("/", var.address_space)[1]) >= 16 &&
      tonumber(split("/", var.address_space)[1]) <= 20 &&
      can(regex("^(10\\.|172\\.(1[6-9]|2[0-9]|3[01])\\.|192\\.168\\.)", var.address_space)),
      false
    )
    error_message = "Use a private IPv4 CIDR from /16 to /20."
  }
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}
