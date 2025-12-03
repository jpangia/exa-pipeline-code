# Description
This is a Continuous Integration pipeline written to support the `exa` project ([original repository](https://github.com/ogham/exa)). 
Exa is a replacement for the classic `ls` command written in Rust.
This pipeline runs a combination of style checking, linting, unit tests, and integration tests on newly 
pushed code. If development code is pushed, only style checking, linting, and unit tests are run.
If release code is pushed, style checks, linting, unit tests, and integration tests are all run. 
Then, if the tests all pass, a debian package is built and uploaded as a Github Actions artifact to go with
the release.


# Project Proposal
[see this document](./docs/proposal/project-proposal.md)

# Files
The application that this pipeline is built for is found at: [`./exa-pipelined`](./exa-pipelined/)

The pipeline code can be found in [`./.github/workflows`](./.github/workflows/)

Non-code deliverables and a few development notes can be found in [`./docs`](./docs)

### [`./docker`](./docker/)
Contains Dockerfiles for all Docker images used in the pipeline, as well as a helper script to
make pushing the images to Dockerhub easier.

## Workflow descriptions
Below are the Github Actions Workflows written for this project.
All workflows are found in [`./.github/workflows`](./.github/workflows/).

### [`dev.yml`](./.github/workflows/dev.yml)
The workflow to run on development or feature branches. Triggered by pushing to any branch that
is not `main` and not a branch with name beginning in `release-`. Runs style checking, linting, and
unit testing.

### [`build.yml`](./.github/workflows/build.yml)
Reusable workflow file. Defines a reusable workflow that builds the `exa-pipelined-code` project with 
a configurable `profile` parameter that sets the target profile for which to compile.

### [`clippy.yml`](./.github/workflows/clippy.yml)
Reusable workflow file. Defines a reusable workflow that lints the `exa-pipelined-code` project with 
Rust's linter `clippy`. Configurable profile.

### [`integration-tests.yml`](./.github/workflows/integration-tests.yml)
Reusable workflow file. Defines a reusable workflow to run integration tests on the 
`exa-pipelined-code` project. Uses a matrix strategy to run integration tests using both
a Debian-based container and an Arch-based container.

### [`release.yml`](./.github/workflows/release.yml)
The workflow to run for a release. Triggered by pushing to either the `main` branch, or
any branch whose name begins with `release-`. Runs style checking, linting, unit testing,
and integration testing, and builds the finished code into a debian package.

### [`rustfmt.yml`](./.github/workflows/rustfmt.yml)
Reusable workflow file. Defines a reusable workflow that checks the code style of the 
`exa-pipelined-code` project with Rust's formatter `rustfmt`. Configurable profile.

### [`unit-tests.yml`](./.github/workflows/unit-tests.yml)
Reusable workflow file. Defines a reusable workflow to run unit tests on the 
`exa-pipelined-code` project. Uses a matrix strategy to run unit tests using both
a Debian-based container and an Arch-based container.

# Team
Just me ([@jpangia](https://github.ncsu.edu/jpangia))

# Timeline

## Key Deadlines
- [x] Proposal due        Oct 28, 11:59PM AOE
- [x] Status Report 1     Nov 11, 11:59PM AOE
- [x] Status Report 2     Nov 18, 11:59PM AOE
- [x] Project due         Dec 2, 11:59PM AOE


TODO:
- [x] turn each TODO into a draft PR after getting clarification on practices and repo structure
- [x] get code running
- [x] build stages
- [x] clippy
- [x] rustfmt
- [x] Unit tests written
- [x] cargo test stage
- [x] build deb
- [x] integration tests
- [x] Last: Enable branch protection rules on `main` and `release-*` branches