variable "allow_users_to_change_password" {
  description = "Whether IAM users in the account are allowed to change their own passwords without administrator intervention. CIS recommends `true` so users can rotate compromised credentials themselves without a helpdesk round-trip. Default `true`."
  type        = bool
  default     = true
}

variable "hard_expiry" {
  description = "Whether expired passwords prevent users from updating their password at next login (`true`) or are still allowed to be changed by the user themselves (`false`). When `true`, an administrator MUST reset an expired user's password — the user cannot do it themselves. Default `false` for operational safety; flip to `true` only in regulated environments with a 24/7 helpdesk SLA. Only meaningful when `max_password_age` is set."
  type        = bool
  default     = false
}

variable "max_password_age" {
  description = "Number of days after which IAM user passwords expire. Set to `null` (default) to disable password expiration. NIST SP 800-63B argues AGAINST periodic forced rotation as a control, and CIS v3.0 dropped this requirement; default `null` reflects that modern guidance. If your compliance regime still mandates rotation (some PCI-DSS interpretations, some SOC 2 attestors), set explicitly to e.g. `90`. AWS allows 1-1095 (3 years) when set."
  type        = number
  default     = null

  validation {
    condition = var.max_password_age == null ? true : (
      var.max_password_age >= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_max_password_age_min"]) &&
      var.max_password_age <= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_max_password_age_max"])
    )
    error_message = local.metadata.validator_error_messages["aws_iam_account_password_policy_max_password_age_min"]
  }
}

variable "minimum_password_length" {
  description = "Minimum length, in characters, allowed for IAM user passwords. CIS AWS Foundations Benchmark (v1.5 and v3.0) recommends `14`. AWS allows 6-128. Default `14`."
  type        = number
  default     = 14

  validation {
    condition = (
      var.minimum_password_length >= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_min_password_length_min"]) &&
      var.minimum_password_length <= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_min_password_length_max"])
    )
    error_message = local.metadata.validator_error_messages["aws_iam_account_password_policy_min_password_length_min"]
  }
}

variable "password_reuse_prevention" {
  description = "Number of previous passwords AWS remembers and forbids the user from reusing. CIS recommends `24` (the AWS maximum). Set to `null` to disable reuse prevention. AWS allows 1-24 when set. Default `24`."
  type        = number
  default     = 24

  validation {
    condition = var.password_reuse_prevention == null ? true : (
      var.password_reuse_prevention >= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_password_reuse_prevention_min"]) &&
      var.password_reuse_prevention <= tonumber(local.metadata.validator_expressions["aws_iam_account_password_policy_password_reuse_prevention_max"])
    )
    error_message = local.metadata.validator_error_messages["aws_iam_account_password_policy_password_reuse_prevention_min"]
  }
}

variable "require_lowercase_characters" {
  description = "Whether IAM user passwords must contain at least one lowercase character (a-z). CIS-aligned default `true`."
  type        = bool
  default     = true
}

variable "require_numbers" {
  description = "Whether IAM user passwords must contain at least one numeric character (0-9). CIS-aligned default `true`."
  type        = bool
  default     = true
}

variable "require_symbols" {
  description = "Whether IAM user passwords must contain at least one of the non-alphanumeric symbols AWS recognises (`! @ # $ % ^ & * ( ) _ + - = [ ] { } | '`). CIS-aligned default `true`."
  type        = bool
  default     = true
}

variable "require_uppercase_characters" {
  description = "Whether IAM user passwords must contain at least one uppercase character (A-Z). CIS-aligned default `true`."
  type        = bool
  default     = true
}
