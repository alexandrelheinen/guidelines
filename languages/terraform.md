# Terraform

## Formatting and validation

`terraform fmt` is the formatter, and its output is the style. CI checks
it without writing:

```bash
terraform fmt -check -recursive
terraform validate
```

Add a linter such as `tflint` for provider-specific rules, and a security
scanner such as `tfsec` or `checkov` for infrastructure that is exposed
to the internet.

## Version pinning

Pin the Terraform version and every provider version in a
`required_providers` block, and commit `.terraform.lock.hcl` so every
machine and CI run resolves the same provider builds.

```hcl
terraform {
  required_version = ">= 1.6"
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}
```

## Layout and naming

- One directory per root module and per environment, with separate state
  for each environment.
- Resource and module names: `snake_case`, descriptive of the role
  (`cloudflare_workers_script.api`).
- Variables and outputs: `snake_case`, each with a `description` and an
  explicit `type`.
- Split a large configuration into `main.tf`, `variables.tf`,
  `outputs.tf`, and `versions.tf`.
- A variable, output, or tag that carries a physical quantity, a
  duration, or a size states its unit in its `description`, following
  [style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation).

## State and secrets

- Store state in a remote backend with locking, and keep state files out
  of git.
- Mark secret variables and outputs as `sensitive = true`, and read
  secrets from a secret store or CI credentials instead of committing
  them in `.tfvars` files. See
  [workflow/delivery.md](../workflow/delivery.md#credentials).

## Changes

Review `terraform plan` output in the pull request before `apply`, and
apply from CI or from a documented, reviewed procedure rather than from
an unrecorded local run.
