#!/bin/bash

set -e

export test_containers='arhc-integration ubuntu-integration arch-rust debian-rust ubuntu-rust'
export version=1.90

for tag in $test_containers
do
    cd $tag
    docker build -t jpangia/$tag:$version .
    docker push jpangia/$tag:$version
    cd ..
done