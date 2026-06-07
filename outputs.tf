output "id" {
  description = "Resource id of the account password policy. AWS returns the literal string `iam-account-password-policy` — the resource is a singleton per AWS account. Useful for `terraform import` operations."
  value       = aws_iam_account_password_policy.this.id
}

output "expire_passwords" {
  description = "Computed by AWS: `true` when `max_password_age` is set (passwords expire), `false` otherwise. Useful as a compliance probe for policies that mandate expiration without hardcoding the rotation window."
  value       = aws_iam_account_password_policy.this.expire_passwords
}

output "max_password_age" {
  description = "Pass-through of var.max_password_age, in days. `null` when password expiration is disabled. Surfaced for downstream audit / compliance tooling."
  value       = aws_iam_account_password_policy.this.max_password_age
}

output "minimum_password_length" {
  description = "Pass-through of var.minimum_password_length, in characters. Surfaced for downstream audit / compliance tooling that needs to assert the configured minimum."
  value       = aws_iam_account_password_policy.this.minimum_password_length
}

output "password_reuse_prevention" {
  description = "Pass-through of var.password_reuse_prevention. `null` when reuse prevention is disabled, otherwise the count of previously-used passwords AWS forbids reusing (1-24). Surfaced for downstream audit / compliance tooling."
  value       = aws_iam_account_password_policy.this.password_reuse_prevention
}
