<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-aws-iam-account-password-policy

Terraform building block managing the singleton AWS IAM account password policy. CIS-aligned secure defaults.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Importing existing resources](#importing-existing-resources)
- [Gotchas](#gotchas)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_aws"></a> [aws](#requirement\_aws) (5.100.0)

## Providers

The following providers are used by this module:

- <a name="provider_aws"></a> [aws](#provider\_aws) (5.100.0)

## Required Inputs

No required inputs.

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_allow_users_to_change_password"></a> [allow\_users\_to\_change\_password](#input\_allow\_users\_to\_change\_password)

Description: Whether IAM users in the account are allowed to change their own passwords without administrator intervention. CIS recommends `true` so users can rotate compromised credentials themselves without a helpdesk round-trip. Default `true`.

Type: `bool`

Default: `true`

### <a name="input_hard_expiry"></a> [hard\_expiry](#input\_hard\_expiry)

Description: Whether expired passwords prevent users from updating their password at next login (`true`) or are still allowed to be changed by the user themselves (`false`). When `true`, an administrator MUST reset an expired user's password — the user cannot do it themselves. Default `false` for operational safety; flip to `true` only in regulated environments with a 24/7 helpdesk SLA. Only meaningful when `max_password_age` is set.

Type: `bool`

Default: `false`

### <a name="input_max_password_age"></a> [max\_password\_age](#input\_max\_password\_age)

Description: Number of days after which IAM user passwords expire. Set to `null` (default) to disable password expiration. NIST SP 800-63B argues AGAINST periodic forced rotation as a control, and CIS v3.0 dropped this requirement; default `null` reflects that modern guidance. If your compliance regime still mandates rotation (some PCI-DSS interpretations, some SOC 2 attestors), set explicitly to e.g. `90`. AWS allows 1-1095 (3 years) when set.

Type: `number`

Default: `null`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_minimum_password_length"></a> [minimum\_password\_length](#input\_minimum\_password\_length)

Description: Minimum length, in characters, allowed for IAM user passwords. CIS AWS Foundations Benchmark (v1.5 and v3.0) recommends `14`. AWS allows 6-128. Default `14`.

Type: `number`

Default: `14`

### <a name="input_password_reuse_prevention"></a> [password\_reuse\_prevention](#input\_password\_reuse\_prevention)

Description: Number of previous passwords AWS remembers and forbids the user from reusing. CIS recommends `24` (the AWS maximum). Set to `null` to disable reuse prevention. AWS allows 1-24 when set. Default `24`.

Type: `number`

Default: `24`

### <a name="input_require_lowercase_characters"></a> [require\_lowercase\_characters](#input\_require\_lowercase\_characters)

Description: Whether IAM user passwords must contain at least one lowercase character (a-z). CIS-aligned default `true`.

Type: `bool`

Default: `true`

### <a name="input_require_numbers"></a> [require\_numbers](#input\_require\_numbers)

Description: Whether IAM user passwords must contain at least one numeric character (0-9). CIS-aligned default `true`.

Type: `bool`

Default: `true`

### <a name="input_require_symbols"></a> [require\_symbols](#input\_require\_symbols)

Description: Whether IAM user passwords must contain at least one of the non-alphanumeric symbols AWS recognises (`! @ # $ % ^ & * ( ) _ + - = [ ] { } | '`). CIS-aligned default `true`.

Type: `bool`

Default: `true`

### <a name="input_require_uppercase_characters"></a> [require\_uppercase\_characters](#input\_require\_uppercase\_characters)

Description: Whether IAM user passwords must contain at least one uppercase character (A-Z). CIS-aligned default `true`.

Type: `bool`

Default: `true`

## Outputs

The following outputs are exported:

### <a name="output_expire_passwords"></a> [expire\_passwords](#output\_expire\_passwords)

Description: Computed by AWS: `true` when `max_password_age` is set (passwords expire), `false` otherwise. Useful as a compliance probe for policies that mandate expiration without hardcoding the rotation window.

### <a name="output_id"></a> [id](#output\_id)

Description: Resource id of the account password policy. AWS returns the literal string `iam-account-password-policy` — the resource is a singleton per AWS account. Useful for `terraform import` operations.

### <a name="output_max_password_age"></a> [max\_password\_age](#output\_max\_password\_age)

Description: Pass-through of var.max\_password\_age, in days. `null` when password expiration is disabled. Surfaced for downstream audit / compliance tooling.

### <a name="output_minimum_password_length"></a> [minimum\_password\_length](#output\_minimum\_password\_length)

Description: Pass-through of var.minimum\_password\_length, in characters. Surfaced for downstream audit / compliance tooling that needs to assert the configured minimum.

### <a name="output_password_reuse_prevention"></a> [password\_reuse\_prevention](#output\_password\_reuse\_prevention)

Description: Pass-through of var.password\_reuse\_prevention. `null` when reuse prevention is disabled, otherwise the count of previously-used passwords AWS forbids reusing (1-24). Surfaced for downstream audit / compliance tooling.

## Resources

The following resources are used by this module:

- [aws_iam_account_password_policy.this](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/iam_account_password_policy) (resource)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

This module is a Tier-2 (T2.03) Identity primitive in the wanted-cloud AWS
catalog. It wraps the **singleton** `aws_iam_account_password_policy`
resource — there is exactly one such policy per AWS account, and the
Terraform resource id is the literal string `iam-account-password-policy`.
Defaults are aligned to the CIS AWS Foundations Benchmark (v1.5 and v3.0)
so applying with no overrides produces a baseline-compliant policy out of
the box.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "password_policy" {
  source  = "wanted-cloud/iam-account-password-policy/aws"
  version = "~> 0.1"
}
```

### CIS baseline — apply with defaults

```hcl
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
```

### Strict rotation — forced expiry and hard expiry

```hcl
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
```

## Importing existing resources

When an account password policy already exists (it predates Terraform
management, was configured via the console, or was set by an org-level
baseline tool), import it before the first `terraform apply`. The import
id is the literal string `iam-account-password-policy` — there is only one
policy per account, and AWS does not namespace it:

```bash
terraform import 'module.password_policy.aws_iam_account_password_policy.this' iam-account-password-policy
```

After import, run `terraform plan` and reconcile any drift between the
current AWS state and the module inputs (most commonly `minimum_password_length`,
`password_reuse_prevention`, and `max_password_age`).

## Gotchas

Read these before applying in any account that matters.

| # | Gotcha | Mitigation |
|---|---|---|
| 1 | **Singleton per AWS account.** There can be exactly one `aws_iam_account_password_policy` per account; the Terraform resource id is the literal string `iam-account-password-policy`. Using `for_each` over this module at the root will race two writes against the same global resource — the last apply silently wins and overwrites the other definition with no warning. | Instantiate the module exactly once per account (per provider alias). Multi-account fanout belongs at the provider/alias layer, not at module-instance level. |
| 2 | **The resource is non-taggable.** `aws_iam_account_password_policy` exposes no `tags` argument in the AWS provider schema (v5.x), so this module deliberately omits `var.tags`. The module-identity `wanted-cloud:*` tags in `local.definitions.tags` are tracked only for catalog bookkeeping and are NOT applied to the resource. | Apply governance tags at the account or OU level instead (T1.01 / T1.02). |
| 3 | **No `timeouts {}` block.** The provider does not expose timeouts for this resource. `var.metadata.resource_timeouts` is still surfaced for cross-module consistency but cannot be wired here — overrides on this module are silently inert. | None required; just be aware overriding timeouts has no effect on this resource. |
| 4 | **CIS-aligned defaults are intentionally strict.** Applying the module with no overrides produces a CIS AWS Foundations Benchmark-compliant policy: 14-char minimum, all character classes required, 24-password reuse memory, self-service password change enabled. Existing IAM users with weaker passwords WILL be forced to change at next login. | Communicate the rollout to affected users in advance. For phased adoption, override `minimum_password_length` and the per-class requirements progressively rather than applying the strict baseline against a population of legacy passwords. |
| 5 | **NIST vs CIS on rotation.** `max_password_age` defaults to `null` (no expiration). NIST SP 800-63B argues AGAINST forced periodic rotation as a control (it encourages weaker, more predictable passwords), and CIS v3.0 dropped the rotation control. Some compliance regimes (certain PCI-DSS interpretations, some SOC 2 attestors, government frameworks) still require it. | Set `max_password_age` explicitly (e.g. `90`) only when an external compliance requirement leaves no other option. The strict-rotation example demonstrates the override. |
| 6 | **`hard_expiry = true` locks users out.** When an expired password is encountered and `hard_expiry` is `true`, the user CANNOT change the password at next login themselves — only an administrator reset recovers the account. Default `false` is safer operationally. | Only set `hard_expiry = true` in regulated environments with a 24/7 helpdesk SLA. Pair it with a documented account-recovery runbook. |
| 7 | **`minimum_password_length` is bounded 6-128.** AWS rejects values outside this range. The module's input validator catches this at plan time. | Use 14 (CIS default) for a baseline-compliant policy; raise to 16+ only when consumer-side password managers can handle the increase without UX friction. |
| 8 | **`password_reuse_prevention` is bounded 1-24** at the AWS limit. Default `24` (the maximum) tracks the last 24 passwords. Set to `null` to disable reuse prevention entirely. | Keep at 24 unless a compelling reason exists to lower it; reuse prevention has near-zero operational cost. |
| 9 | **`max_password_age` is bounded 1-1095** (3 years) when set. AWS rejects values outside this range. Set to `null` to disable expiration. | If your compliance regime mandates rotation, a 90-day window is conventional; longer windows (180, 365) reduce helpdesk load while still meeting many controls. |

## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->
