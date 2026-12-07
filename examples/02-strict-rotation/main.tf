terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.100.0"
    }
  }
}

# Strict enterprise policy with forced rotation and hard expiry.
#
# Tightens the CIS baseline (see examples/01-cis-baseline) for compliance
# regimes that still mandate periodic password rotation — some PCI-DSS
# interpretations, certain SOC 2 attestors, and various government
# frameworks. Note that NIST SP 800-63B explicitly argues AGAINST periodic
# forced rotation as a security control (it encourages weaker, more
# predictable passwords); only adopt this profile when an external compliance
# requirement leaves no other option.
#
# `hard_expiry = true` means an expired password CANNOT be changed at next
# login by the user — only an administrator reset recovers the account. Only
# safe in environments with a 24/7 helpdesk SLA.
module "password_policy" {
  source = "../.."

  minimum_password_length = 16
  max_password_age        = 90
  hard_expiry             = true
}
