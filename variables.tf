variable "role_name" {
  description = "Name of the IAM role to associate with this instance profile"
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9+=,.@_-]+$", var.role_name))
    error_message = "role_name must contain only valid IAM role name characters."
  }
}

variable "path" {
  description = "Path for the instance profile"
  type        = string
  default     = "/"
  validation {
    condition     = can(regex("^/", var.path))
    error_message = "path must start with /."
  }
}
