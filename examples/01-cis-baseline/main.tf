terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.100.0"
    }
  }
}

# CIS AWS Foundations Benchmark baseline.
#
# Applying this module with no overrides produces a password policy that
# satisfies the CIS v1.5 / v3.0 password-policy controls out of the box:
#   - minimum_password_length      = 14
#   - require_lowercase_characters = true
#   - require_uppercase_characters = true
#   - require_numbers              = true
#   - require_symbols              = true
#   - allow_users_to_change_password = true
#   - password_reuse_prevention    = 24 (AWS maximum)
#   - max_password_age             = null (no forced rotation — see Gotchas)
#
# Forced rotation is intentionally NOT in the baseline: NIST SP 800-63B argues
# against periodic rotation as a control and CIS v3.0 dropped the requirement.
# See examples/02-strict-rotation for the override pattern when a compliance
# regime still mandates rotation.
module "password_policy" {
  source = "../.."
}
