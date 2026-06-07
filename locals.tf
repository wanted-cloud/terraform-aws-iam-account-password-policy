locals {
  // Here you can define module metadata
  definitions = {
    // Identity tags tracked for catalog bookkeeping. NOT applied to any AWS
    // resource — `aws_iam_account_password_policy` is non-taggable per the
    // provider schema (v5.x). Surfaced here so org tooling can correlate the
    // module instance with its T2.03 catalog entry.
    tags = {
      ManagedBy             = "Terraform"
      "wanted-cloud:module" = "terraform-aws-iam-account-password-policy"
      "wanted-cloud:tier"   = "T2.03"
    }
    validator_expressions = {
      // AWS IAM Account Password Policy resource.
      // All values are stringified numbers consumed via tonumber(...). Marker
      // keys (no regex), since these are numeric range checks.
      //
      // minimum_password_length: AWS allows 6-128.
      aws_iam_account_password_policy_min_password_length_min = "6"
      aws_iam_account_password_policy_min_password_length_max = "128"
      // password_reuse_prevention: AWS allows 1-24 when set (null = no policy).
      aws_iam_account_password_policy_password_reuse_prevention_min = "1"
      aws_iam_account_password_policy_password_reuse_prevention_max = "24"
      // max_password_age: AWS allows 1-1095 days (3 years) when set
      // (null = no expiration).
      aws_iam_account_password_policy_max_password_age_min = "1"
      aws_iam_account_password_policy_max_password_age_max = "1095"
    }
    validator_error_messages = {
      // AWS IAM Account Password Policy resource.
      aws_iam_account_password_policy_min_password_length_min       = "minimum_password_length must be between 6 and 128 characters (AWS hard limits)."
      aws_iam_account_password_policy_password_reuse_prevention_min = "password_reuse_prevention must be between 1 and 24 when set (AWS hard limits). Set to null to disable password reuse prevention."
      aws_iam_account_password_policy_max_password_age_min          = "max_password_age must be between 1 and 1095 days (AWS hard limits — max is 3 years) when set. Set to null to disable password expiration."
    }
  }
}
