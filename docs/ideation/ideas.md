# questions:
## how much development should we be doing for the code base of the project? 
Can we fork a random project off github and write a pipeline for it?

if yes, a few ideas:
- https://github.com/elkowar/pipr
- https://github.com/rrethy/tcount
- https://github.com/rabite0/hunter
- https://github.com/ogham/dog
- https://github.com/ogham/exa [most promising]
- https://github.com/willdoescode/nat

if no, a few projects I've thought about, but are in various stages of done-ness
- js2mouse (read inputs from a usb game controller and produce mouse and keyboard inputs; functional, but not sure how to automate tests, and requires connected usb device)
- backup server (the coding would be mostly some python scripts to run a commandline tool)
- UI front-end for rsync for ad-hoc wifi network file transfer (no code, just ideas and frameworks)
- python timer app (semi-functional. Doesn't play sounds. Counts a timer down, but it's not visually smooth. Primarily a UI app, so don't know if it's appropriate)

## what should quality gates look like?
are they as simple as if a pipeline stage fails, then the PR isn't allowed to merge?

Should they be enforced by policy, or by programatic rules?

## assuming we follow the pipeline diagram, what would UAT look like?
UAT sounds like it would be a manual process, so I'm not sure how it could be incorporated into a pipeline

# notes
This is the pipeline that we'll model our project on
![pipeline](image.png)

# things to include (rough list)
- vcl setup script (save unityid to a .gitignore'd file)
- docker image for dev build and development
- docker image for release build
- docker image for unit testing
- provision staging env to write logs to a persistent location (ncsu Google Drive?)
- create release tag or branch as last step?