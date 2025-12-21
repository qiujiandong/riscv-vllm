FROM openeuler:24.03-lts-sp2 AS build

ENV PREBUILT_WHEELS_URL="https://github.com/qiujiandong/riscv-vllm/releases/download/v0.1.0/vllm-v0.11.x-riscv64-deps-wheels.tar.gz"
WORKDIR /tmp/wheels

RUN yum update -y && \
    yum install -y \
    curl \
    gzip \
    python-pip \
    tar && \
    yum clean all

RUN curl --continue-at - --retry 3 \
    -L ${PREBUILT_WHEELS_URL} -o wheels.tar.gz && \
    tar -xzf wheels.tar.gz && \
    rm wheels.tar.gz

ENV VLLM_RELEASE_URL="https://github.com/qiujiandong/riscv-vllm/releases/download/v0.1.0/vllm-0.11.1.dev0+gb8b302cde.d20251116.cpu-cp311-cp311-linux_riscv64.whl"
RUN curl --continue-at - --retry 3 \
    -L -O ${VLLM_RELEASE_URL}

RUN pip install --upgrade pip && \
    mkdir -p /app/python_env && \
    pip install --target /app/python_env --no-cache-dir --no-index --find-links . *

RUN rm -rf /tmp/wheels/*

FROM openeuler:24.03-lts-sp2 AS release

RUN yum update -y && \
    yum install -y \
    numactl-libs \
    g++ \
    openssl \
    python3-devel \
    libgfortran \
    libsndfile \
    libjpeg && \
    yum clean all

COPY --from=build /app/python_env /app/python_env

ENV PYTHONPATH="/app/python_env"
ENV PATH="/app/python_env/bin:${PATH}"
ENV LD_PRELOAD="/usr/lib64/libgfortran.so.5"

WORKDIR /workspace
CMD ["bash"]
