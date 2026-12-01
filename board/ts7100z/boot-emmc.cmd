load mmc 0:1 0x82000000 /boot/zImage
load mmc 0:1 0x84000000 /boot/imx6ul-ts7100-1.dtb
setenv bootargs console=ttymxc0,115200
bootz 0x82000000 - 0x84000000
