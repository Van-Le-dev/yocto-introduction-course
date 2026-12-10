    ### Get make
    sudo apt update
    sudo apt install make
    
    ### Get toolchain
    wget https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2024.05-1.tar.xz
    tar -xf aarch64--glibc--stable-2024.05-1.tar.xz  
    
    ### Import toolchain
    export CROSS_COMPILE=aarch64-linux-
    export PATH="$PWD/aarch64--glibc--stable-2024.05-1/bin:$PATH"
    
    make

{   
    echo '### file hello'
    file Release/hello
    echo '### file libmessage.so'
    file Release/libmessage.so

    echo '### hello: dynamic dependencies and runtime search path ==='
    aarch64-linux-readelf -dW Release/hello

    echo '### libmessage.so: dynamic dependencies and runtime search path ==='
    aarch64-linux-readelf -dW Release/libmessage.so

    echo '### hello: dynamic symbols ==='
    aarch64-linux-readelf --dyn-syms -W Release/hello

    echo '### libmessage.so: dynamic symbols ==='
    aarch64-linux-readelf --dyn-syms -W Release/libmessage.so

    echo '## hello dependencies / runtime path --'
    aarch64-linux-readelf -dW Release/hello | grep -E 'NEEDED'

    echo '## hello references message --'
    aarch64-linux-readelf --dyn-syms -W Release/hello | grep -E 'message|UND'

    echo '## libmessage.so defines message --'
    aarch64-linux-readelf --dyn-syms -W Release/libmessage.so | grep -E 'message|FUNC'
} 2>&1 | tee verification_output.log

### Get build.log
{
    printf 'CROSS_COMPILE=%s\n' "$CROSS_COMPILE"
    "${CROSS_COMPILE}gcc" --version &&
    make clean &&
    make
} 2>&1 | tee build.log
build_status=${PIPESTATUS[0]}
printf 'Build exit status: %d\n' "$build_status" | tee -a build.log
