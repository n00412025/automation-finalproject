resource "azurerm_public_ip" "lb_pip" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = var.lb_sku
  allocation_method   = "Static"
  zones               = var.public_ip_zones
  domain_name_label   = var.dns_label
  tags                = var.tags
}

resource "azurerm_lb" "lb" {
  name                = var.lb_name
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = var.lb_sku
  tags                = var.tags

  frontend_ip_configuration {
    name                 = var.frontend_name
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
}

resource "azurerm_lb_backend_address_pool" "pool" {
  name            = var.backend_pool_name
  loadbalancer_id = azurerm_lb.lb.id
}

resource "azurerm_lb_probe" "probe" {
  name                = var.probe.name
  loadbalancer_id     = azurerm_lb.lb.id
  protocol            = var.probe.protocol
  port                = var.probe.port
  interval_in_seconds = var.probe.interval
}

resource "azurerm_lb_rule" "rule" {
  name                           = var.rule.name
  loadbalancer_id                = azurerm_lb.lb.id
  protocol                       = var.rule.protocol
  frontend_port                  = var.rule.frontend_port
  backend_port                   = var.rule.backend_port
  frontend_ip_configuration_name = var.frontend_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.pool.id]
  probe_id                       = azurerm_lb_probe.probe.id
  # The VMs have their own public IPs for outbound traffic.
  disable_outbound_snat = true
}

resource "azurerm_network_interface_backend_address_pool_association" "backend" {
  for_each                = var.backend_nics
  network_interface_id    = each.value.nic_id
  ip_configuration_name   = each.value.ip_configuration_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.pool.id
}
