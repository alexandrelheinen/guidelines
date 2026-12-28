# HTML and CSS

## HTML

- Use semantic elements (`header`, `nav`, `main`, `article`, `section`,
  `footer`) instead of generic containers where an element matches the
  content.
- Give every page one `h1`, and keep heading levels in order.
- Give every `img` an `alt` attribute, empty only when the image is
  decorative.
- Associate every form control with a `label`.
- Set the document language with `lang` on the `html` element.
- Escape text and attributes that come from content or user input before
  inserting them into markup.
- Keep content readable when JavaScript fails to load, as
  [js.md](js.md#static-site--no-bundler-projects) requires for static sites.

## CSS

- Define colors, spacing, and type scales as custom properties on `:root`
  or a theme scope, and reference those tokens instead of repeating raw
  values.
- Prefer class selectors over ids and deep descendant selectors, so
  specificity stays predictable.
- Keep generated stylesheets generated: edit the source (for example the
  Tailwind input file) and rebuild, rather than editing the generated CSS.
- Indent with 2 spaces.

## Validation

Check HTML with a validator or the project's link checker, and run the
CSS through the project's formatter or linter when one is configured.
A broken internal link or an invalid document fails the check.
