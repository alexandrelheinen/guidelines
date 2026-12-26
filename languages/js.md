# JavaScript

Two valid patterns are in active use, depending on project type: pick the
one that matches what you are building, do not default to the app-style
tooling for a static site.

## App-style projects (bundled, tested, monorepo-friendly)

- Flat ESLint config (`eslint.config.mjs`) shared from a single package in
  a monorepo, re-exported by each workspace rather than duplicated.
- Prettier: `semi: true`, `singleQuote: true`, `trailingComma: "all"`,
  `printWidth: 100`, `tabWidth: 2`.
- React is the usual UI library for app-style work in this family. Keep
  guidance at that level here: hooks, components, and the React ESLint
  plugins below. Framework-specific advice (Next.js routing, App Router,
  or a Next-only bundler setup) belongs in the project or in an official
  stack skill, and must not override a non-Next project's chosen bundler
  (CRA, Vite, Parcel, or none).
- `eslint-plugin-react` + `eslint-plugin-react-hooks` recommended rules
  where React is in use.
- Prefer a version-synced official React or framework skill, pinned
  in-repo, over inventing parallel UI guidance here. See
  [agents/skills.md](../agents/skills.md).
- CI runs lint with zero tolerance: `--max-warnings 0`.
- Workspace-internal imports use a consistent scope prefix
  (`@scope/package-name`), never relative paths that reach across package
  boundaries (`../../other-package/src/...`).

## Static-site / no-bundler projects

- Vanilla JS (or a small library already loaded, like D3), no bundler:
  `<script>` tags or inline scripts in templates is the established
  pattern, not a shortcut to replace later.
- Do not introduce a Node/webpack build step for a static site without an
  explicit spec and sign-off: it changes the deploy model for everyone
  touching the project afterward.
- Client-side behavior must degrade gracefully if JS fails to load; the
  content must still be readable without it.

## Minimum tooling

Every JavaScript codebase, including a small service, a worker, or a set
of scripts, runs ESLint and Prettier as the minimum tooling. CI fails on
any lint finding or any file Prettier would reformat:

```bash
npx eslint . --max-warnings 0
npx prettier --check .
```

Commit the ESLint flat config and the Prettier configuration beside the
code, using the settings listed above for app-style projects.

## Shared, regardless of project type

- Prefix intentionally unused parameters with `_`, enforced via ESLint's
  `argsIgnorePattern: '^_'` where a linter is present (see
  [style/naming.md](../style/naming.md#intentionally-unused-parameters)).
- `camelCase` for variables and functions, `PascalCase` for
  classes/components, `UPPER_CASE` for module-level constants.

## Node.js services and edge workers

A backend service or an edge worker (for example a Cloudflare Worker)
written in plain JavaScript follows the app-style tooling above: ESLint
with a flat config, Prettier, and lint with `--max-warnings 0`. Beyond
that:

- Use ES modules (`import`/`export`) and the runtime APIs of the target
  platform. Keep Node.js built-in modules out of a worker unless the
  platform documents compatibility for them.
- Read configuration and secrets from environment bindings or the
  platform secret store, never from committed source. Validate them at
  startup, as
  [style/errors.md](../style/errors.md#validate-at-boundaries-trust-internals)
  describes.
- Keep request handlers small: parse and validate the request, call a
  function that holds the logic, and map the result to a response.
- Return explicit status codes and a consistent JSON error shape.

## Documentation comments

Document every exported function, class, and module-level constant with a
JSDoc block. In plain JavaScript, JSDoc types (`@param {string} name`,
`@returns {Promise<Response>}`) give editors and `tsc --checkJs` the type
information the language itself lacks. Enable `// @ts-check` at the top
of a file, or `checkJs` in a `jsconfig.json`, to check those types.

```js
/**
 * Creates a session token that expires after the configured lifetime.
 *
 * @param {string} accountId Account that owns the session.
 * @param {number} lifetime Lifetime in seconds.
 * @returns {Promise<string>} Signed session token.
 */
export async function createSession(accountId, lifetime) {
  // ...
}
```

JSDoc comments state units, scales, and valid ranges as
[style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation)
requires, and follow the prose rules in
[agents/writing.md](../agents/writing.md).
