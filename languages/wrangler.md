# Wrangler

Configuration for Cloudflare Workers, and for Pages projects deployed
through Wrangler. JavaScript and TypeScript rules for the worker code
itself live in [js.md](js.md#nodejs-services-and-edge-workers) and
[ts.md](ts.md).

## Configuration

- Commit `wrangler.toml`, `wrangler.json`, or `wrangler.jsonc` beside the
  worker source, and set `main` to the entry module.
- Pin `compatibility_date`, and list `compatibility_flags` explicitly when
  the worker needs them.
- Name bindings (`DB`, `STATUS_CACHE`) after their role, and use the same
  binding name in code and configuration.
- Put non-secret configuration in `[vars]`. Validate required variables at
  startup and refuse to serve when one is missing, as
  [style/errors.md](../style/errors.md#validate-at-boundaries-trust-internals)
  describes.
- Declare each environment (`[env.production]`) in the same file rather
  than keeping a separate copy of the configuration.

## Secrets

Set secrets with `wrangler secret put <NAME>`. Never commit a secret in
the Wrangler configuration, and never print one in a log. See
[workflow/delivery.md](../workflow/delivery.md#credentials).

## Local development and deployment

- Develop and test with `wrangler dev`, using local bindings.
- Apply database migrations for a D1 binding from the configured
  `migrations_dir`, following [sql.md](sql.md#dialect-and-migrations).
- Deploy from CI or from a documented procedure, and check the deployed
  worker responds as expected before reporting the deployment as done.
