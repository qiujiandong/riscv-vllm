#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
pushd $SCRIPT_DIR > /dev/null

DOWNLOAD_URL=https://github.com/qiujiandong/riscv-vllm/releases/download/v0.1.0/openEuler-24.03-lts-sp2-docker-rootfs.riscv64.tar.xz
# download rootfs
if [[ ! -f openEuler-docker-rootfs.riscv64.tar.xz ]]; then
    curl -L $DOWNLOAD_URL -o openEuler-docker-rootfs.riscv64.tar.xz
fi
# build docker image
docker buildx build --platform linux/riscv64 -t openeuler:24.03-lts-sp2 .

popd > /dev/null
