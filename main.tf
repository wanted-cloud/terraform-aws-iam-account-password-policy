/*
 * # wanted-cloud/terraform-aws-iam-account-password-policy
 *
 * Terraform building block managing the singleton AWS IAM account password policy. CIS-aligned secure defaults.
 */

# SINGLETON-PER-ACCOUNT RESOURCE.
#
# `aws_iam_account_password_policy` represents account-wide IAM configuration.
# There can be exactly ONE per AWS account — the Terraform resource id is the
# literal string "iam-account-password-policy" and AWS does not namespace
# instances. Consumers MUST instantiate this module at most once per provider
# alias / per account; using `for_each` over this module at the root will race
# two writes against the same global resource and the last apply silently wins,
# overwriting the other definition. See the README "Gotchas" section.
#
# The resource is also non-taggable (no `tags` argument in the AWS provider
# schema v5.x — verified via `terraform providers schema -json`) and exposes
# no `timeouts {}` block, so neither is wired here.
resource "aws_iam_account_password_policy" "this" {
  allow_users_to_change_password = var.allow_users_to_change_password
  hard_expiry                    = var.hard_expiry
  max_password_age               = var.max_password_age
  minimum_password_length        = var.minimum_password_length
  password_reuse_prevention      = var.password_reuse_prevention
  require_lowercase_characters   = var.require_lowercase_characters
  require_numbers                = var.require_numbers
  require_symbols                = var.require_symbols
  require_uppercase_characters   = var.require_uppercase_characters

  # NOTE: no `tags` argument (resource is non-taggable per AWS provider v5.x).
  # NOTE: no `timeouts {}` block (provider does not expose one for this
  # resource). Module-level `var.metadata.resource_timeouts` remains surfaced
  # via metadata.tf for cross-module consistency but cannot be wired here.
}
