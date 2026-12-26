# SQL

## Dialect and migrations

Pick one database engine and dialect per project, and record it in the
project's own guidelines. Schema changes land as numbered, ordered
migration files (`0001_create_sessions.sql`) applied by one migration
tool or script, the same way locally and in CI. A migration that has
been applied to a shared environment stays unchanged; a correction lands
as a new migration.

## Formatting

- Write SQL keywords in `UPPER_CASE` (`SELECT`, `FROM`, `WHERE`,
  `CREATE TABLE`) and identifiers in `snake_case`.
- Put each major clause on its own line, and one column per line in a
  column list longer than a few entries.
- End every statement with a semicolon.
- Keep lines within 100 columns.
- Use a formatter such as `sqlfluff format` or `pg_format` in CI when the
  project has more than a handful of SQL files, with its configuration
  committed beside the code.

## Naming

- Tables and columns: `snake_case`. Pick singular or plural table names
  per project and keep that choice everywhere.
- Primary keys: `id`. Foreign keys: `<referenced_table_singular>_id`
  (`patient_id`).
- Constraints and indexes carry a prefix and the columns they cover:
  `pk_sessions`, `fk_sessions_patient_id`, `uq_users_email`,
  `idx_sessions_started_at`.
- Timestamps end in `_at` (`created_at`, `expires_at`) and use a type
  with a time zone (`timestamptz` in PostgreSQL), stored in UTC.
- A boolean column reads as a predicate: `is_active`, `has_consent`.

The [who_what rule](../style/naming.md#the-who_what-rule-for-physical-and-measured-variables)
applies to columns that store a physical quantity. A migration or schema
comment states the unit, scale, or valid range of such a column, as
[style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation)
requires.

## Queries and safety

- Pass values as bound parameters from application code. Building SQL by
  concatenating user input opens the door to injection.
- List columns explicitly in `SELECT` and `INSERT` instead of `SELECT *`,
  so a schema change cannot silently change the result shape.
- Declare `NOT NULL`, `CHECK`, `UNIQUE`, and foreign key constraints in
  the schema, so the database enforces the invariants that every caller
  depends on.
- Wrap a multi-statement change in a transaction.
- Give every query that feeds a list an explicit `ORDER BY`.

## Comments

Use `--` comments for the reason behind a non-obvious constraint, index,
or migration step. Use `COMMENT ON TABLE` and `COMMENT ON COLUMN` for
schema documentation that database tooling can read.

## Testing

Run migrations from an empty database in CI, and test queries and
constraints against a real instance of the chosen engine rather than a
different engine with different SQL semantics.
