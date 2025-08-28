resource "azurerm_public_ip" "appgw_pip" {
  name                = "pip-appgw"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_application_gateway" "appgw" {
  name                = "agw-${var.app_name}"
  resource_group_name = var.resource_group_name
  location            = var.location

  sku {
    name = "Standard_v2" 
    tier = "Standard_v2"
  }

  autoscale_configuration {
    min_capacity = 1
    max_capacity = 3
  }

  gateway_ip_configuration {
    name      = "appGatewayIpConfig"
    subnet_id = var.subnet_appgw_id
  }

  frontend_port {
    name = "port80"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontendPublicIp"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }

  backend_address_pool {
    name = "bePool"
  }

  backend_http_settings {
    name                               = "beHttp"
    port                               = 80
    protocol                           = "Http"
    cookie_based_affinity              = "Disabled"
    request_timeout                    = 30
    probe_name                         = "health"
    pick_host_name_from_backend_address = true
  }

  http_listener {
    name                           = "listener80"
    frontend_ip_configuration_name = "frontendPublicIp"
    frontend_port_name             = "port80"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "rule1"
    rule_type                  = "Basic"
    http_listener_name         = "listener80"
    backend_address_pool_name  = "bePool"
    backend_http_settings_name = "beHttp"
    priority                   = 1
  }

  probe {
    name                                     = "health"
    protocol                                 = "Http"
    path                                     = "/"
    interval                                 = 30
    timeout                                  = 30
    unhealthy_threshold                      = 3
    pick_host_name_from_backend_http_settings = true
  }

  tags = var.tags
}



resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = var.app_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.instance_size
  instances           = var.instance_count
  admin_username      = var.vm_admin_username


  admin_ssh_key {
    username   = var.vm_admin_username
    public_key = var.ssh_public_key
  }

  upgrade_mode = "Automatic"

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  network_interface {
    name    = "vmss-ni"
    primary = true

    ip_configuration {
      name      = "vmss-ipcfg"
      primary   = true
      subnet_id = var.subnet_vm_id
      application_gateway_backend_address_pool_ids = [
        for p in azurerm_application_gateway.appgw.backend_address_pool : p.id
      ]
    }
  }


  custom_data = base64encode(templatefile("${path.module}/userdata.tpl", {
    db_host = var.db_host,
    db_user = var.db_user,
    db_pass = var.db_password,
    db_name = var.db_name
  }))

  tags = var.tags
}

resource "azurerm_monitor_autoscale_setting" "vmss_scale" {
  name                = "autoscale-vmss-${var.app_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
  target_resource_id  = azurerm_linux_virtual_machine_scale_set.vmss.id

  profile {
    name = "default"

    capacity {
      default = var.autoscale_min
      minimum = var.autoscale_min
      maximum = var.autoscale_max
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_linux_virtual_machine_scale_set.vmss.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "GreaterThan"
        threshold          = var.autoscale_cpu_high
      }
      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT5M"
      }
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_linux_virtual_machine_scale_set.vmss.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT10M"
        time_aggregation   = "Average"
        operator           = "LessThan"
        threshold          = var.autoscale_cpu_low
      }
      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT10M"
      }
    }
  }

  tags = var.tags
}