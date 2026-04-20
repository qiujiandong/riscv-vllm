# RISC-V vLLM

This repository is my submission for [Problem 2 of the 3rd RISC-V Basic Software and Application Innovation Competition](https://competition.openatom.tech/competitionInfo?id=9c361093bf6d0c4c8241f2682afbe2b9).
The competition submission is available in the [official competition repository](https://openatom.tech/2025nist/88b7524ab23119567685113c8b40fa05/tree/master/).

The main goal of this project is to make vLLM v0.11.0 run on a riscv64 environment based on openEuler 24.03 LTS SP2.

## Build Images

The QEMU version used for this project is v10.1.2, installed from source. `binfmt` is also required so Docker can build images for non-native architectures.

```bash
docker run --privileged --rm tonistiigi/binfmt --install all
```

```bash
# build the base image
bash ./docker/openeuler/24.03-lts-sp2/build.sh
# build the develop image
bash ./docker/openeuler-vllm-dev/v0.11.x/build.sh
# build the release image
bash ./docker/openeuler-vllm-rel/v0.11.x/build.sh
```

The development image is intended for source development. It installs the required dependencies, but does not install the vLLM package.

The release image is intended for ready-to-run usage. It includes the full vLLM package.

## How to Run

> [!NOTE]
> Install `binfmt` with `docker run --privileged --rm tonistiigi/binfmt --install all` before starting the Docker images.

### Development

Development is based on the vLLM source tree, so initialize the vLLM submodule first:

```bash
git submodule update --init --recursive
```

Start the development container and attach to it:

```bash
# start the container
docker-compose -f docker-compose.dev.yml up -d
# attach to the container
docker-compose -f docker-compose.dev.yml exec openeuler-vllm bash
# stop the container
docker-compose -f docker-compose.dev.yml down
```

Build and install vLLM in editable mode, or build a wheel for release:

```bash
# develop package
VLLM_TARGET_DEVICE=cpu pip install -e . --no-build-isolation
# release package
VLLM_TARGET_DEVICE=cpu python3 -m build --wheel --no-isolation
```

### Release

Start the release container and attach to it:

```bash
# start the container
docker-compose -f docker-compose.rel.yml up -d
# attach to the container
docker-compose -f docker-compose.rel.yml exec openeuler-vllm bash
# stop the container
docker-compose -f docker-compose.rel.yml down
```

### Testing

Run the offline throughput benchmark as described in the [vLLM benchmarking documentation](https://docs.vllm.ai/en/latest/benchmarking/cli/#offline-throughput-benchmark):

```bash
vllm bench throughput --model "Qwen/Qwen2.5-7B-Instruct" --dataset-name sonnet --dataset-path sonnet.txt --num-prompts 1
```

<div align="center">
  <a href="https://www.youtube.com/watch?v=zeqajoOAQNE">
    <img src="https://img.youtube.com/vi/zeqajoOAQNE/maxresdefault.jpg" alt="Watch the demo video" style="width:100%;">
  </a>
</div>
