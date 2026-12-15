variable "role_name" {
  description = "The name of the IAM role."
  type        = string
}

variable "role_path" {
  description = "The path to the IAM role."
  type        = string
  default     = "/"
}

variable "role_description" {
  description = "The description of the IAM role."
  type        = string
  default     = null
}

variable "assume_role_policy" {
  description = "The policy that grants an entity permission to assume the role (JSON string)."
  type        = string
}

variable "managed_policy_arns" {
  description = "List of ARNs of AWS managed or customer-managed policies to attach to the role."
  type        = list(string)
  default     = []
}

variable "inline_policy" {
  description = "An optional inline policy document (JSON string) to attach to the role."
  type        = string
  default     = null
}

variable "max_session_duration" {
  description = "Maximum session duration (in seconds) that you want to set for the specified role (between 3600 and 43200)."
  type        = number
  default     = 3600

  validation {
    condition     = var.max_session_duration >= 3600 && var.max_session_duration <= 43200
    error_message = "The max_session_duration value must be between 3600 and 43200 seconds."
  }
}

variable "permissions_boundary" {
  description = "The ARN of the policy that is used to set the permissions boundary for the role."
  type        = string
  default     = null
}

variable "tags" {
  description = "Key-value mapping of tags for the IAM role."
  type        = map(string)
  default     = {}
}
