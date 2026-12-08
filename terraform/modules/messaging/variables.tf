variable "name_prefix" {
  description = "Prefix for all resource names, e.g. rewardstream-dev."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{3,40}$", var.name_prefix))
    error_message = "name_prefix must be 3-40 chars: lowercase letters, digits, hyphens."
  }
}

variable "raw_message_delivery" {
  description = "Deliver the raw message body (true) or the SNS JSON envelope (false). Must match how the consumer parses messages."
  type        = bool
}

variable "visibility_timeout_seconds" {
  description = "SQS visibility timeout. Must be longer than the consumer's batch timeout."
  type        = number
  default     = 30

  validation {
    condition     = var.visibility_timeout_seconds >= 0 && var.visibility_timeout_seconds <= 43200
    error_message = "visibility_timeout_seconds must be between 0 and 43200."
  }
}

variable "max_receive_count" {
  description = "Receives before a message moves to the DLQ."
  type        = number
  default     = 3

  validation {
    condition     = var.max_receive_count >= 1 && var.max_receive_count <= 1000
    error_message = "max_receive_count must be between 1 and 1000."
  }
}

variable "message_retention_seconds" {
  description = "How long the main queue keeps unprocessed messages (default 4 days)."
  type        = number
  default     = 345600

  validation {
    condition     = var.message_retention_seconds >= 60 && var.message_retention_seconds <= 1209600
    error_message = "message_retention_seconds must be between 60 and 1209600."
  }
}

variable "alarm_actions" {
  description = "ARNs notified when the DLQ alarm fires (e.g. an SNS topic). Empty = alarm state only."
  type        = list(string)
  default     = []
}
