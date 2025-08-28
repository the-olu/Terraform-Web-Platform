variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group where resources will be created."
}

variable "location" {
  type        = string
  description = "Azure region where resources will be deployed."
}

variable "subnet_appgw_id" {
  type        = string
  description = "The ID of the Application Gateway subnet."
}

variable "subnet_vm_id" {
  type        = string
  description = "The ID of the Virtual Machine subnet."
}

variable "app_name" {
  type        = string
  description = "Name of the application to be deployed."
  default = "myapp"
}

variable "vm_admin_username" {
  type        = string
  description = "Admin username for the Virtual Machines."
  default     = "azureuser"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key used for VM authentication."
}

variable "db_host" {
  type        = string
  description = "Hostname or IP address of the database server."
}

variable "db_user" {
  type        = string
  description = "Username for connecting to the database."
}

variable "db_password" {
  type        = string
  description = "Password for connecting to the database."
}

variable "db_name" {
  type        = string
  description = "Name of the database to connect to."
}

variable "instance_size" {
  type        = string
  default     = "Standard_B2s"
  description = "Size/sku of the Virtual Machine instances."
}

variable "instance_count" {
  type        = number
  default     = 2
  description = "Number of Virtual Machine instances to deploy."
}

variable "autoscale_cpu_high" {
  type        = number
  default     = 70
  description = "CPU percentage threshold to trigger scale out (increase instances)."
}

variable "autoscale_cpu_low" {
  type        = number
  default     = 20
  description = "CPU percentage threshold to trigger scale in (reduce instances)."
}

variable "autoscale_max" {
  type        = number
  default     = 5
  description = "Maximum number of instances allowed in the autoscale group."
}

variable "autoscale_min" {
  type        = number
  default     = 2
  description = "Minimum number of instances allowed in the autoscale group."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A mapping of resource tags to assign to all resources."
}
