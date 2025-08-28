variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group where resources will be created."
}

variable "location" {
  type        = string
  description = "Azure region where resources will be deployed."
}

variable "nat_egress_ip" {
  type        = string
  description = "The public IP address to be used for NAT egress traffic."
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

variable "sku_name" {
  type        = string
  default     = "B_Standard_B1ms"
  description = "The SKU (compute tier/size) for the database server."
}

variable "mysql_version" {
  type        = string
  default     = "8.0.21"
  description = "Version of the database engine to use (MySQL version)."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A mapping of resource tags to assign to all resources."
}
