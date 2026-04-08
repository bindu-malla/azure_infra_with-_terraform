#.......Standarad Load Balancer.....#
resource "azurerm_lb" "lb_01" {
  name="lb_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  sku = "Standard" 
  frontend_ip_configuration {
    name = "frontend_ip"
    public_ip_address_id = azurerm_public_ip.pip_01.id
  }
}

#.....Backend Address Pool......#
resource "azurerm_lb_backend_address_pool" "lb_backend_pool" {
  name = "lb_backend_pool"
  loadbalancer_id = azurerm_lb.lb_01.id
}

#.....Health Probe....#
resource "azurerm_lb_probe" "lb_http_probe" {
  name="lb_http_probe"
  loadbalancer_id = azurerm_lb.lb_01.id
  protocol = "Tcp"
  port = 80
}

#....Load Balancing Rule.....#
resource "azurerm_lb_rule" "lb_http_rule" {
    name="lb_http_rule"
    loadbalancer_id = azurerm_lb.lb_01.id
    protocol = "Tcp"
    frontend_port = 80
    backend_port = 80
    frontend_ip_configuration_name = "frontend_ip"
    backend_address_pool_ids = [azurerm_lb_backend_address_pool.lb_backend_pool.id]
    probe_id = azurerm_lb_probe.lb_http_probe.id
  
}

#.......Attaching VM TO Backend Pool....#
resource "azurerm_network_interface_backend_address_pool_association" "lb_backend_nic_association" {
    network_interface_id = azurerm_network_interface.nic_01.id
    ip_configuration_name = "internal"
    backend_address_pool_id = azurerm_lb_backend_address_pool.lb_backend_pool.id
  
}

# How It Works
# User → Public IP → Load Balancer → Backend Pool (VMs)