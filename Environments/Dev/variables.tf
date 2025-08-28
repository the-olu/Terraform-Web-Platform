variable "location" {
  type        = string
  description = "Azure region where resources will be deployed."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group where resources will be created."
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

variable "app_name" {
  type        = string
  description = "Name of the application to be deployed."
}

variable "vm_admin_username" {
  type        = string
  description = "Administrator username for the Virtual Machines."
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key used for Virtual Machine authentication."
}

variable "db_admin_user" {
  type        = string
  description = "Administrator username for the database server."
}

variable "db_admin_password" {
  type        = string
  description = "Administrator password for the database server."
}

variable "db_name" {
  type        = string
  description = "Name of the database to be created/used."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A mapping of resource tags to assign to all resources."
}

