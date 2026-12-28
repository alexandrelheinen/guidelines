# Kotlin

## Toolchain

Pin the Kotlin version, the Android Gradle Plugin version, and library
versions in a Gradle version catalog (`gradle/libs.versions.toml`), and
build through the committed Gradle wrapper (`./gradlew`) so a developer
machine and CI use the same toolchain. Set the JVM target and the Java
compatibility level explicitly in the module build file, and keep them
equal.

## Formatting

Follow the official Kotlin coding conventions: 4-space indentation, no
wildcard imports, and braces on the same line. When the project adopts
`ktlint` or the Kotlin Gradle formatter, commit its configuration and run
it in check mode in CI.

## Naming

Kotlin keeps the conventions of the Kotlin style guide, which match
[style/naming.md](../style/naming.md#casing-by-construct) for types:

- Classes, interfaces, objects, and type parameters: `PascalCase`.
- Functions, properties, and local variables: `camelCase`.
- Constants (`const val` and top-level `val` constants): `UPPER_SNAKE_CASE`.
- Packages: lowercase, without underscores.
- A file that holds one top-level type takes that type's name
  (`StatusPayloadParser.kt`).

## Null safety and errors

- Prefer non-null types. Use `!!` only when a comment states why the value
  cannot be null.
- Model an expected failure as a sealed result type returned to the caller,
  and reserve exceptions for failures the caller cannot handle locally. See
  [style/errors.md](../style/errors.md).
- Validate external input, such as a network payload, at the boundary and
  reject a document that breaks its contract instead of filling defaults.

## Documentation

Document public declarations with KDoc (`/** ... */`). State units, scales,
and valid ranges for documented quantities, as
[style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation)
requires.

## Testing

- Unit tests live under `src/test`, and instrumented tests under
  `src/androidTest` for Android modules.
- Use JUnit, and coroutine test utilities for suspending code.
- Run Android lint and the unit tests from the project's validation script,
  for example `./gradlew lint testDebugUnitTest`.
- Name tests as behavior statements, per
  [style/naming.md](../style/naming.md#test-naming).
