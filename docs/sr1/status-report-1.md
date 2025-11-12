# Status Report 1
Team: me ([@jpangia](https://github.ncsu.edu/jpangia))

## Accomplishments
- Build stages ([dev](https://github.ncsu.edu/jpangia/exa-pipeline-code/issues/1) and [release](https://github.ncsu.edu/jpangia/exa-pipeline-code/issues/2))
- [clippy linter stage](https://github.ncsu.edu/jpangia/exa-pipeline-code/issues/3)
  - [fault injection](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/25b3e08787b358b024fe52237108319345708264#diff-7458a0453d38d6ce92595985765ddbddab9999d67cc37415ddd80b9b6e804bc0)
  - [fixing commit](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/30491727359ddb55dcca9bffdf7c6f5fbd32c5a4)
- [rustfmt style checker](https://github.ncsu.edu/jpangia/exa-pipeline-code/pull/13)
  - [fault injection](https://github.ncsu.edu/jpangia/exa-pipeline-code/pull/13/commits/795e1ec6c8af10382952c49084ab5c20602a6539)
- [unit testing stage](https://github.ncsu.edu/jpangia/exa-pipeline-code/pull/15) (WIP)
  - [injected fault](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/7e2071dbb66b53aa294ac61746eeafd2634a4519)
  - [fixed fault](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/5b1db466aa01209c834fd2281020762c5d306e24)

## Next Steps
- test prod unit tests
- implement integration test pipeline
- implement debian packaging
- (stretch goal) implement Snyk scanning

## Retrospective
### What Didn't Work
Github Actions, particularly in the area of implementing code reuse with Reusable Workflows had a steep learning curve and was quite un-intuitive for me. I have experience with Gitlab CI, which I found quite intuitive with its object-oriented-like code reuse constructs. Reusable Workflows are focused more on being packageable and self-contained, which took some getting used to.

Also, I spent 1-2 hours trying to debug why my release pipeline workflows weren't running. Then I realized I wasn't properly reading the Github Actions web UI, and the release pipeline was running correctly.

### What Worked
Once I understood Reusable Workflows, I was able to use them effectively to easily write dev and release version of pipeline jobs.

### What to do Differently
I need to pay more attention to UI details. Like with the lost 1-2 hours, I cause myself problems by missing details.