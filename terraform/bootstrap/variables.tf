variable "region" {
  description = "Region for the state bucket."
  type        = string
  default     = "ap-south-1"
}

variable "account_id" {
  description = "The only AWS account this root may touch (provider allowed_account_ids guard). Set via TF_VAR_account_id."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id must be exactly 12 digits."
  }
}
