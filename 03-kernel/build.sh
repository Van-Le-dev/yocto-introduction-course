{
    echo "Clone Linux"
    git clone --branch rpi-6.18.y --depth=1 https://github.com/raspberrypi/linux

    echo "Get toolchain"
    wget https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2024.05-1.tar.xz
    tar -xf aarch64--glibc--stable-2024.05-1.tar.xz  
    
    echo "Import toolchain"
    export PATH="$PWD/aarch64--glibc--stable-2024.05-1/bin:$PATH"
    export CROSS_COMPILE=aarch64-buildroot-linux-gnu-
    export ARCH=arm64
    
    echo "Generate config"
    make bcm2711_defconfig
    
    echo "Apply local version tag"
    scripts/config --set-str LOCALVERSION "-v8-Ivan"
    make olddefconfig
    
    echo "Build Linux"
    make
    
} 2>&1 | tee build.log
