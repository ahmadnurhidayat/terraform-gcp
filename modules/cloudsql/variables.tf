variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "instance_name" {}
variable "database_version" {}
variable "tier" {}

variable "database_type" {
  description = "mysql or postgresql"
  type        = string
  validation {
    condition     = contains(["mysql", "postgresql"], var.database_type)
    error_message = "Must be mysql or postgresql."
  }
}

variable "edition" {
  default = "ENTERPRISE"
}

# Disk
variable "disk_autoresize" {
  type    = bool
  default = true
}

variable "disk_autoresize_limit" {
  type    = number
  default = 0
}

variable "disk_size" {
  type    = number
  default = 10
}

variable "disk_type" {
  default = "PD_SSD"
}

# Auth
variable "root_password" {
  sensitive = true
}

variable "user_name" {
  default = ""
}

variable "user_password" {
  sensitive = true
  default   = ""
}

variable "additional_users" {
  type = list(object({
    name            = string
    password        = string
    host            = optional(string, "")
    random_password = optional(bool, false)
  }))
  sensitive = true
  default   = []
}

variable "additional_databases" {
  type = list(object({
    name      = string
    charset   = optional(string, "")
    collation = optional(string, "")
  }))
  default = []
}

# Protection
variable "deletion_protection" {
  type    = bool
  default = true
}

variable "random_instance_name" {
  type    = bool
  default = false
}

variable "enable_default_db" {
  type    = bool
  default = true
}

variable "enable_default_user" {
  type    = bool
  default = true
}

# Network
variable "ip_configuration" {
  type = object({
    ipv4_enabled                                  = optional(bool, false)
    private_network                               = optional(string, "")
    require_ssl                                   = optional(bool, false)
    allocated_ip_range                            = optional(string, null)
    authorized_networks                           = optional(list(map(string)), [])
    enable_private_path_for_google_cloud_services = optional(bool, false)
  })
  default = {}
}

variable "database_flags" {
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}

# Backup
variable "backup_configuration" {
  type = object({
    enabled                        = optional(bool, true)
    start_time                     = optional(string, "03:00")
    location                       = optional(string, null)
    point_in_time_recovery_enabled = optional(bool, true)
    transaction_log_retention_days = optional(string, "7")
    retained_backups               = optional(number, 7)
    retention_unit                 = optional(string, "COUNT")
  })
  default = {}
}

# Maintenance
variable "maintenance_window_day" {
  type    = number
  default = 3
}

variable "maintenance_window_hour" {
  type    = number
  default = 19
}

variable "maintenance_window_update_track" {
  default = "stable"
}

# Insights
variable "insights_config" {
  type = object({
    query_insights_enabled  = optional(bool, true)
    query_plans_per_minute  = optional(number, 5)
    query_string_length     = optional(number, 4500)
    record_application_tags = optional(bool, false)
    record_client_address   = optional(bool, false)
  })
  default = null
}

variable "read_replicas" {
  type    = list(any)
  default = []
}
