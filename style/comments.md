# Comments

Two stances coexist across current projects, chosen by language and by how
public/stable the surface is. Pick per-project, but pick deliberately and
say so in the project's own guideline file: do not mix silently.

## Default philosophy

Code should be self-explanatory through naming and structure. Comment only
non-obvious logic, business rules, or a constraint that is not visible from
the code itself (a workaround for a specific bug, a hidden invariant, why an
optimization exists). Do not narrate what the code already says. A comment
that belongs is the short argument in
[writing.md](../agents/writing.md#argument), one claim a reader of the
code cannot see, and the reason that claim holds.

Every comment, including Doxygen, dartdoc, JSDoc, rustdoc, and docstring
blocks, follows the prose rules in
[agents/writing.md](../agents/writing.md): US English, the plain keyboard
hyphen, straight quotes, and positive, direct phrasing. A comment
describes the code as it is, and leaves issue numbers, dates, and the
history of earlier versions to the issue tracker and git.

This is the default for Python application code, JS/TS, and Rust, and it
governs private/internal C++ functions even in projects that require
Doxygen on public APIs (see below).

## Public API documentation is mandatory at library/module boundaries

For any public API surface (a public C++ header, a published Python
package, a shared library used by other projects), documentation is
mandatory, not optional, because the reader cannot fall back on reading the
implementation.

**C / C++**: Doxygen `/** */` blocks on every public class, function, and
method. Required tags:
- `@brief`: one line
- `@param`: one per parameter
- `@return`: for any non-void return
- `@throws`: for any exception the caller must handle

**Python**: Google-style docstrings on every public module, class, and
function. Required sections when applicable: `Args`, `Returns`, `Raises`,
`Yields`. A one-line docstring is enough for anything whose behavior is
fully captured by its name and signature; use the full section format when
there is more to say.

```python
def haversine_distance(lat1: float, lon1: float, lat2: float, lon2: float) -> float:
    """Great-circle distance between two WGS84 points, in meters.

    Args:
        lat1: Latitude of the first point, in degrees.
        lon1: Longitude of the first point, in degrees.
        lat2: Latitude of the second point, in degrees.
        lon2: Longitude of the second point, in degrees.

    Returns:
        Distance in meters.
    """
```

**Rust**: `///` doc comments on every public item, using rustdoc's
headings for the same sections: `# Arguments`, `# Returns`, `# Errors`
for anything returned as `Err`, `# Panics` for a caller bug, and
`# Examples` for a doctest, in that order where they apply. Enforced by
the `missing_docs` lint in the workspace lint table. See
[languages/rs.md](../languages/rs.md#documentation) for the full mapping
and an example.

## Units, scales, and ranges in documentation

The [who_what rule](naming.md#the-who_what-rule-for-physical-and-measured-variables)
keeps the unit out of the identifier, so the documentation comment carries
it. Every documented parameter, return value, field, and constant states
its unit, and a dimensionless or normalized value states its scale and
valid range instead. The rule applies to every documentation format:
Doxygen, dartdoc, JSDoc, rustdoc, and Python docstrings.

- A physical quantity names its unit in words or as a symbol after the
  description: "Timeout in milliseconds.", "Frame width, in pixels.",
  "Heading, in radians."
- A normalized or scored value names its scale and range: "Activity
  estimate in the range [0, 1].", "Confidence as a percentage from 0 to
  100."
- A timestamp or duration names its clock and its unit: "Capture time in
  microseconds since the start of the stream."
- A coordinate names its frame and normalization: "Horizontal position,
  normalized to the raw frame width, in the range [0, 1]."
- An index, count, or identifier with a bound states the bound:
  "Zero-based channel index, less than the channel count."

```cpp
/**
 * @brief Estimates chewing activity from one upright frame.
 *
 * @param width Frame width in pixels.
 * @param height Frame height in pixels.
 * @param capture_time Capture time in microseconds since the stream start.
 * @return Activity estimate in the range [0, 1].
 */
float estimate_activity(const uint8_t *frame, int width, int height,
                        int64_t capture_time);
```

A member documented on its own line follows the same rule:

```cpp
struct CameraOptions {
    int width;         ///< Requested frame width in pixels.
    int height;        ///< Requested frame height in pixels.
    double frame_rate; /**< Requested frame rate in hertz. */
};
```

## Member comments

Document a struct or class member with a trailing documentation comment
on the member's own line, `///<` or `/**< */`, or with a
documentation block on the line directly above it. Pick one form per
file. The trailing form suits short members, and the block above suits a
member whose description needs more than one line.

## What never needs a comment

- A test's `describe`/`it` or function name, if it already states the
  behavior being verified: do not add a comment above it repeating the name.
- A type hint or the parameter list itself: do not restate types in prose.
- The obvious control flow (`# loop over sensors` above a `for sensor in
  sensors:` is noise).

## Comments do not quote configuration

See [parameters.md](parameters.md). A comment describes logic and invariants.
It does not restate a YAML number, and it does not claim what happens at a
particular shipped setting. Provenance for a value lives beside that value
in configuration or in a measurements document.

## `any`/escape-hatch justification

Any use of a type-system escape hatch (`any` in TypeScript, `# type: ignore`
in Python, `unsafe` in Rust/C++) requires a one-line comment immediately
above it explaining why it is necessary. This is the one case where a
comment is mandatory regardless of the project's general comment
philosophy.
