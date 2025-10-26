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
![Diagram](./pipeline-design.png)

## Debug Build
Here we build the code with debug flags enabled in the compiler, and debugging-appropriate optimizations. 

This will be done in a standard Rust via rustup Docker container, possibly with additional project dependencies installed. 

## Optimized Build
Here we build the code with production-level optimizations and no debug flags. This build is used for testing code before releasing it.

This will likely be done using the same container as the Debug Build stage.

## Validation
Here we run style checking and linting of the code before we test it. We will use [`rustfmt`](https://github.com/rust-lang/rustfmt) for format checking, and linting will be done using [`clippy`](https://github.com/rust-lang/rust-clippy). If significant limitations are encountered, we may switch to other tools.

This will be done in dedicated Docker images: one with `rustfmt` installed, another with `clippy` installed

## Unit Tests
Here, we run unit tests defined for each of the application's functions. 

This will likely be done using the same container as the build stages.

## Build Debian Package
Here we will generate a debian package from the project code. This will be done either [`cargo-bundle`](https://github.com/burtonageo/cargo-bundle) or [`cargo-deb`](https://github.com/kornelski/cargo-deb).

A dedicated Docker container will be used, with the appropriate tool installed.

## Integration Tests
Here we run larger integration tests that reflect real usage of the application, using scripted invocations of the application along with evaluation of the output and system state after application execution. 

The environment will differ slightly depending on what stage triggered the integration test stage. If the debian package build triggers the integration tests, the app will be installed using the debian package. If the release code triggered the integration tests, the app will be installed from source using `cargo`.

Integration tests will be run on a bare-metal server provisioned using an Ansible playbook.

## Release
Here we create a tag and release for the newly validated release code. The release will be hosted in the app repo, and will include both source code, and the generated debian package.

## stretch goal
If there is time, it would be nice to integrate code security scanning with [Snyk](https://snyk.io/product/snyk-code/) ([plans](https://snyk.io/plans/)). They [support Rust](https://docs.snyk.io/supported-languages/supported-languages-list/rust) and offer [100 free scans per month](https://snyk.io/blog/snyk-code-now-available-free-sast/)