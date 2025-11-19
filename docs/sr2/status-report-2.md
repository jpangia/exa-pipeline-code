# Status Report 2
Team: me ([@jpangia](https://github.ncsu.edu/jpangia))

## Accomplishments
- integration tests ([initial](https://github.ncsu.edu/jpangia/exa-pipeline-code/pull/16) [additional](https://github.ncsu.edu/jpangia/exa-pipeline-code/pull/17))
  - [fault injection](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/895cce3f0008e613b933216589247f36f81f6294)
  - [fixed](https://github.ncsu.edu/jpangia/exa-pipeline-code/commit/5e1f2ec8994ebec3c59a46694cd2914f55ed3d52)
  - note: In order to test these release pipeline changes, I worked on a separate [`release-test`](https://github.ncsu.edu/jpangia/exa-pipeline-code/tree/release-test) branch, and merged changes in that branch into the branch in the above PRs

## Next Steps
- implement debian packaging
- given time constraints, it may not be feasible to run integration tests on the built debian package. 
- report
- video


## Retrospective
### What Didn't Work
Converting the existing unit tests from a Vagrant-managed vm to Docker images was time-consuming. Since this project interacts with the file system, the test files have to be created with particular attributes, otherwise the integration tests would fail. Test output was overwhelming and difficult to read due to ANSI control sequences, so it was difficult tell why test cases were failing. 

### What Worked
I checked the config files associated with the integration tests to see what commands were being run in the failing test cases. Then I ran the same commands in my integration test Docker containers, and in the Vagrant integration test vm. Using this, I was able to identify missing configurations that were causing the tests to fail in the integration test containers

### What to do Differently
Next time I'm debugging test cases, I need to not treat them as a black box. If things start breaking I need to look into what the test case actually does and run those steps myself to observe the process.