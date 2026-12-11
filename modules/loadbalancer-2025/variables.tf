variable "rg_name" {
  description = "Resource group for the load balancer"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to the load balancer resources"
  type        = map(string)
}

variable "lb_name" {
  description = "Name of the load balancer"
  type        = string
}

variable "lb_sku" {
  description = "SKU of the load balancer (Basic was retired by Azure in September 2025)"
  type        = string
  default     = "Standard"
}

variable "public_ip_name" {
  description = "Name of the load balancer's public IP address"
  type        = string
}

variable "public_ip_zones" {
  description = "Zones of the load balancer's public IP (all three makes it zone-redundant)"
  type        = list(string)
  default     = ["1", "2", "3"]
}

variable "dns_label" {
  description = "DNS label of the load balancer's public IP (must start with a letter)"
  type        = string
}

variable "frontend_name" {
  description = "Name of the frontend IP configuration"
  type        = string
  default     = "frontend"
}

variable "backend_pool_name" {
  description = "Name of the backend address pool"
  type        = string
  default     = "linux-backend-pool"
}

variable "probe" {
  description = "Health probe settings"
  type = object({
    name     = string
    protocol = string
    port     = number
    interval = number
  })
  default = {
    name     = "http-probe"
    protocol = "Tcp"
    port     = 80
    interval = 5
  }
}

variable "rule" {
  description = "Load balancing rule settings"
  type = object({
    name          = string
    protocol      = string
    frontend_port = number
    backend_port  = number
  })
  default = {
    name          = "http-rule"
    protocol      = "Tcp"
    frontend_port = 80
    backend_port  = 80
  }
}

variable "backend_nics" {
  description = "NICs placed behind the load balancer, keyed by VM name"
  type = map(object({
    nic_id                = string
    ip_configuration_name = string
  }))
}
