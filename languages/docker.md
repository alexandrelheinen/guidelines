# Docker

## Base images

- Pin the base image to a specific version tag, and pin by digest when the
  image must be reproducible across rebuilds.
- Prefer official or distribution base images that match the deployment
  target.

## Build

- Use multi-stage builds so compilers and build tools stay out of the
  runtime image.
- Install packages with `--no-install-recommends`, and remove package
  lists in the same `RUN` instruction.
- Copy dependency manifests and install dependencies before copying the
  rest of the source, so dependency layers stay cached.
- Add a `.dockerignore` that excludes build output, local caches, and
  version-control metadata.
- Run the application as a non-root user when the image allows it.

## Secrets

Never copy a secret into an image layer or pass one as a build argument
that remains in the image history. Use build secrets
(`RUN --mount=type=secret`) for credentials needed only during the build.
See [workflow/delivery.md](../workflow/delivery.md#credentials).

## Validation

Build the image in CI, and run the project's validation script inside the
container when the container is a supported environment.
