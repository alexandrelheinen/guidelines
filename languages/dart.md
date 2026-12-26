# Dart and Flutter

## Toolchain

Pin the Flutter SDK version per project, in the CI image and in a version
file the local setup reads (for example `.fvmrc` or the `environment.sdk`
constraint in `pubspec.yaml`), so a developer machine and CI analyze the
same language version. Declare Dart package dependencies in
`pubspec.yaml` and commit `pubspec.lock` for applications; libraries may
leave the lock file uncommitted, following the Dart convention.

## Formatting

`dart format` is the formatter, with its default 80-column page width.
It is not configurable by design, so a project accepts its output rather
than maintaining a parallel style. CI checks formatting without writing:

```bash
dart format --output=none --set-exit-if-changed .
```

Any file the formatter would change fails the check.

## Analysis and lints

Run `flutter analyze` (or `dart analyze` for a pure Dart package) and
treat every issue as a failure. Start from the recommended rule set,
`package:flutter_lints/flutter.yaml` for Flutter or
`package:lints/recommended.yaml` for Dart, and enable the documentation
and style lints below in `analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true

linter:
  rules:
    public_member_api_docs: true
    comment_references: true
    slash_for_doc_comments: true
    prefer_single_quotes: true
    require_trailing_commas: true
    unawaited_futures: true
    avoid_dynamic_calls: true
    always_declare_return_types: true
```

`comment_references` reports a dartdoc reference such as `[Type.member]`
that resolves to nothing, so a renamed member cannot leave a broken link
behind. Run `dart doc --dry-run` (or `flutter pub run dart doc`) in CI
for a library that publishes generated documentation.

## Naming

Dart keeps its own idioms, which differ from the C-family defaults in
[style/naming.md](../style/naming.md#casing-by-construct):

- Classes, enums, typedefs, extensions, and type parameters:
  `UpperCamelCase`.
- Libraries, packages, directories, files, and import prefixes:
  `lowercase_with_underscores` (`session_repository.dart`).
- Variables, parameters, functions, methods, and named constructors:
  `lowerCamelCase`.
- Constants: `lowerCamelCase`, as the Dart style guide recommends
  (`defaultTimeout`), in place of `UPPER_CASE`.
- Private declarations start with an underscore (`_controller`).
- A file's name matches the primary type or library it defines, in
  `snake_case`.
- Widget classes name the widget they build (`SessionSummaryCard`), and
  a boolean reads as a predicate (`isLoading`, `hasError`).

The [who_what rule](../style/naming.md#the-who_what-rule-for-physical-and-measured-variables)
applies unchanged: an identifier names the quantity, and the unit lives in
the documentation comment.

## Documentation

Use `///` documentation comments, never `/** */` or `//`, on every
public library, class, member, and top-level declaration. The first
sentence is a one-line summary that ends with a period, because dartdoc
uses it as the summary in generated indexes. Document each parameter,
the return value, and any error the caller must handle in prose or with a
reference in square brackets.

```dart
/// Converts a camera frame to the upright orientation.
///
/// [width] and [height] are the raw frame dimensions in pixels.
/// [rotation] is the clockwise display rotation in degrees, one of
/// 0, 90, 180, or 270.
///
/// Returns the rotated frame, with [Frame.width] and [Frame.height]
/// swapped for a quarter turn.
Frame orientForAnalysis(Uint8List pixels, int width, int height, int rotation) {
  // ...
}
```

Every parameter, field, return value, or constant that carries a physical
quantity, a normalized value, or a bounded measurement states its unit,
scale, or valid range in its documentation comment, as
[style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation)
requires for every language.
Write "in milliseconds", "in pixels", "in degrees", or "in the range
[0, 1]" rather than leaving the reader to infer it from the call sites.

Documentation comments follow the prose rules in
[agents/writing.md](../agents/writing.md), including US English, straight
quotes, and the plain hyphen.

## Project structure

Group application code by feature (`lib/session/`, `lib/settings/`),
with shared widgets under `lib/widgets/` and platform or service
boundaries behind a small interface that tests can replace. Keep widget
`build` methods free of business logic: a widget reads state and renders
it, and a controller, notifier, or repository owns the behavior. Pick one
state-management approach per project and record it in the project's own
guidelines.

## Testing

- Unit and widget tests live under `test/`, mirroring `lib/`, and run
  with `flutter test` or `dart test`.
- Integration tests live under `integration_test/`.
- Test names read as behavior statements, per
  [style/naming.md](../style/naming.md#test-naming).
- Golden tests pin the rendering of a widget; commit the reference images
  and regenerate them deliberately, reviewing the image diff.
- Replace time, network, and platform channels with fakes so a test never
  depends on the wall clock or a device.

## Errors

Throw a specific exception or return a typed result at a boundary, and
handle asynchronous errors where the future is awaited. An unawaited
future hides its failure, which is the reason for the
`unawaited_futures` lint above. See
[style/errors.md](../style/errors.md).
