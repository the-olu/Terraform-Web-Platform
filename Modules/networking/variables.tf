variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group where resources will be created."
}

variable "vnet_name" {
  description = "The name of the virtual network."
  type        = string
  default     = "the-vnet"
}

variable "location" {
  type        = string
  description = "Azure region where resources will be deployed."
}

variable "vnet_cidr" {
  type        = string
  description = "CIDR block for the Virtual Network."
}

variable "subnet_appgw_cidr" {
  type        = string
  description = "CIDR block for the Application Gateway subnet."
}

variable "subnet_vm_cidr" {
  type        = string
  description = "CIDR block for the Virtual Machine subnet."
}

variable "subnet_db_cidr" {
  type        = string
  description = "CIDR block for the Database subnet."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A mapping of resource tags to assign to all resources."
}

