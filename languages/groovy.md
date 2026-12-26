# Groovy and Jenkins pipelines

## Pipeline style

Use declarative pipelines (`pipeline { ... }`) for a `Jenkinsfile`.
Declarative syntax gives stages, post actions, and agent selection a
fixed structure that the linter and the pipeline editor can check. Keep
imperative Groovy (`script { ... }` blocks) for the small pieces that
declarative syntax cannot express.

```groovy
pipeline {
    agent any
    options {
        timestamps()
        timeout(time: 30, unit: 'MINUTES')
    }
    stages {
        stage('Validate') {
            steps {
                sh './scripts/validate.sh'
            }
        }
    }
    post {
        always {
            cleanWs()
        }
    }
}
```

## Formatting

- Indent with 4 spaces, and keep lines within 100 columns.
- Use single-quoted strings unless the string interpolates a value.
- One step per line inside `steps`.

## Shared logic lives in scripts

Put build, test, and packaging logic in versioned shell or language
scripts under `scripts/`, and let the `Jenkinsfile` call them. The same
script then runs locally and in CI, as
[sh.md](sh.md#one-script-same-in-ci-and-local) requires. Shared libraries
suit logic reused across several pipelines.

## Credentials and secrets

Read credentials through the credentials binding
(`withCredentials`, `credentials()`), scoped to the smallest block that
needs them. Never echo a credential, and never pass one on a command line
that a process listing or a build log can show. See
[sh.md](sh.md#never-echo-secrets).

## Reliability

- Set a `timeout` on the pipeline and on long stages.
- Use `post` blocks for cleanup and artifact archiving, so they run on
  failure too.
- Pin the versions of shared libraries and plugins the pipeline depends
  on.
- Name stages after the work they do (`Validate`, `Build packages`,
  `Publish release`).

## Validation

Validate a `Jenkinsfile` before it runs on the controller, with the
Jenkins declarative linter endpoint or a pipeline unit-test framework,
and run the scripts it calls through the project's validation script.
