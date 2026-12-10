# Build Notes

- On a fresh system install make
- Get Bootlin AArch64 glibc stable toolchain
- Add toolchain to PATH and build
```
export CROSS_COMPILE=aarch64-linux-
export PATH="$PWD/aarch64--glibc--stable-2024.05-1/bin:$PATH"
make clean
make
```
# Runtime loader

The executable links against `libmessage.so` with:

```text
-LRelease -lmessage
```

At runtime, use:
```bash
LD_LIBRARY_PATH=Release ./Release/hello
```

# Verification

- Contained in build.log and verification_output.log
- The full toolchain installation, build and verification process can be reproduced with build_verify.sh

# RPI Execution
- Run binary using command as above
```
LD_LIBRARY_PATH=. ./hello
```

#RPI Verification
- RPI execution and verification log in rpi_exec.log
- Output created using run_rpi.sh

