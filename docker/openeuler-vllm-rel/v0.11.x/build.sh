#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
pushd $SCRIPT_DIR > /dev/null

# build docker image
docker buildx build --network=host --platform linux/riscv64 -t openeuler-vllm-rel:v0.11.x .

popd > /dev/null
