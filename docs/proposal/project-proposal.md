# Problem Statement
The problem is that open-source projects can be difficult to install and even harder to contribute to. 
[`exa`](https://github.com/ogham/exa) is an (albeit outdated) open-source rewrite of the Unix utility `ls` written in the Rust programming language

It's important because open source programs make for a healthier freer software ecosystem. Open-source projects are great because they don't cost money to download, and you can always check the code to see what is actually going on. However, open-source projects can also be difficult to use and even harder to contribute to because the number of contributors can result in divergent code styles in different parts of the project.

Our solution is to build a pipeline that will style-check, lint, test, and package `exa` for Debian to help provide a smoother experience for developers and users alike. 
The linting and testing will ensure that the project is cohesive and functional for developers. The style checking will help the project to appearing almost as if it was all written by one developer. Testing program functionality will give confidence that the project is functioning correctly.
Finally, packaging will provide a one-command setup experience for users so that they need not worry about installing dependencies, or even installing Rust in a particular way.

We will refer to this project by the tagline "exa pipelined"

# Use Case
Use Case: Pushing to a feature branch triggers linting, style checking, and unit testing
```
    1. Preconditions
        Self-Hosted Github Actions runner is provisioned
        Docker Images are accessible for linting, style checking, and testing
        Unit tests are written
    2. Main Flow
        Developer will initiate the pipeline by pushing new code changes. The linting, style checking, and unit tests will run. The test results will be reported to the developer.
    3. Subflows
        [S1] The pipeline will run style checking (likely `rustfmt`)
        [S2] The pipeline will compile the code
        [S3] The pipeline will run linting (likely `clippy`)
        [S4] The pipeline will run the unit tests (likely with `cargo test`)
    4. Alternative Flows
        [E1] style check fails
        [E2] compilation fails
        [E3] linting fails 
        [E4] unit tests fail
```

# Pipeline Design
The pipeline is intended to run as follows:

(see the below sections for details on each stage)
![Diagram](./pipeline-design.svg)

## Build

## Validation

## Unit Tests

## Integration Tests

## Build Debian Package

## Release