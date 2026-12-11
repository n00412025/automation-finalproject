variable "rg_name" {
  description = "Resource group that holds the network"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to every network resource"
  type        = map(string)
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space of the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Address prefixes of the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "nsg_name" {
  description = "Name of the network security group"
  type        = string
}

variable "nsg_source_address_prefix" {
  description = "Source addresses allowed by the inbound rules"
  type        = string
  default     = "*"
}

variable "nsg_inbound_rules" {
  description = "Inbound allow rules for the network security group"
  type = list(object({
    name     = string
    priority = number
    port     = string
    protocol = string
  }))
  default = [
    { name = "allow-ssh-22", priority = 100, port = "22", protocol = "Tcp" },
    { name = "allow-rdp-3389", priority = 110, port = "3389", protocol = "Tcp" },
    { name = "allow-winrm-5985", priority = 120, port = "5985", protocol = "Tcp" },
    { name = "allow-http-80", priority = 130, port = "80", protocol = "Tcp" },
  ]
}
