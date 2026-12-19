{
    echo "Clone U-boot v2024.10"
    git clone --branch v2024.10 --depth 1 https://github.com/u-boot/u-boot.git
    
    echo "Install dependencies"
    sudo apt-get update
    sudo apt-get install bc bison build-essential coccinelle \
      device-tree-compiler dfu-util efitools flex gdisk graphviz imagemagick \
      liblz4-tool libgnutls28-dev libguestfs-tools libncurses-dev \
      libpython3-dev libsdl2-dev libssl-dev lz4 lzma lzma-alone openssl \
      pkg-config python3 python3-asteval python3-coverage python3-filelock \
      python3-pkg-resources python3-pycryptodome python3-pyelftools \
      python3-pytest python3-pytest-xdist python3-sphinxcontrib.apidoc \
      python3-sphinx-rtd-theme python3-subunit python3-testtools \
      python3-virtualenv swig uuid-dev
      
    echo "Get toolchain"
    wget https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2024.05-1.tar.xz
    tar -xf aarch64--glibc--stable-2024.05-1.tar.xz  
    
    echo "Import toolchain"
    export PATH="$PWD/aarch64--glibc--stable-2024.05-1/bin:$PATH"
    export CROSS_COMPILE=aarch64-buildroot-linux-gnu-
    export ARCH=arm64
    
    echo "Build U-boot"
    cd u-boot
    make O=uboot-build rpi_4_defconfig
    make O=uboot-build
    
} 2>&1 | tee build.log
