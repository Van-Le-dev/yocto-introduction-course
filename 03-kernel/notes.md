# Build notes

 - run build.sh to clone and build the linux kernel
 - the script appends local tag using this command
 ```
 scripts/config --set-str LOCALVERSION "-v8-Ivan"
 ```
 - the procedure to set the local tag was referenced [here](https://www.raspberrypi.com/documentation/computers/linux_kernel.html)
 - sha256sum 91bdf126a1f9e7bb2c79da1c6140ea470bd8a09d224b5bf585d481c8042e7986  Image
 
# Deployment notes
 - The Image is generated under arch/arm64/boot/
 - Must be copied to the boot partition of the SD card prepared in hw02
 - To allow booting kernel from u-boot, the following commands must be run in u-boot
 ```
 setenv bootcmd "load mmc 0:1 ${kernel_addr_r} Image; booti ${kernel_addr_r} - ${fdt_addr}"
 saveenv
 ```
 These commands set env variable, that instructs u-boot to copy the Image from the 1st partition of the SD card into the specified RAM address and boot the image upon autoboot or when "boot" command is called.

