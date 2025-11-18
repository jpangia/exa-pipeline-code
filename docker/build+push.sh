#!/bin/bash
###
# NOTE: this script assumes you are `docker login`'d to the 
# confirmation line stolen from [stackoverflow](https://stackoverflow.com/a/1885534)
###

set -e

export docker_registry=jpangia
read -p "have you run \`docker login\` for the docker registry $docker_registry? " -n 1 -r
echo   
if [[ $REPLY =~ ^[Yy]$ ]]
then
    export test_containers='arch-integration debian-integration arch-rust debian-rust rust-builder'
    export version=1.90

    for tag in $test_containers
    do
        cd $tag
        docker build -t jpangia/$tag:$version .
        docker push jpangia/$tag:$version
        cd ..
    done
fi



