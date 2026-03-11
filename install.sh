#!/bin/bash
# aic8800 一键编译加载脚本
make -C /lib/modules/$(uname -r)/build M=$PWD ARCH=x86_64 CROSS_COMPILE= KCFLAGS="-w" modules
mkdir -p /lib/modules/$(uname -r)/kernel/drivers/net/wireless/aic8800
cp aic_load_fw/aic_load_fw.ko aic8800_fdrv/aic8800_fdrv.ko /lib/modules/$(uname -r)/kernel/drivers/net/wireless/aic8800/
depmod -a
modprobe aic_load_fw
modprobe aic8800_fdrv
echo "Driver Loaded!"
