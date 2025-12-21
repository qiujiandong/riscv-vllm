FROM scratch
# The original rootfs is downloaded from here
# https://repo.openeuler.org/openEuler-24.03-LTS-SP2/docker_img/riscv64/
ADD openEuler-docker-rootfs.riscv64.tar.xz /
# See more in https://gitee.com/openeuler/cloudnative/issues/I482Q6
RUN ln -sf /usr/share/zoneinfo/UTC /etc/localtime && \
    sed -i "s/TMOUT=300/TMOUT=0/g" /etc/bashrc
CMD ["bash"]
