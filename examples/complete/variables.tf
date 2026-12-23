variable "trusted_account_id" {
  description = "ID of the AWS account allowed to assume the role"
  type        = string
}

variable "external_id" {
  description = "ExternalId the trusted account must send"
  type        = string
}
