#!/system/bin/sh
# Baseline ZRAM helper for SM-A205F (4096 MB, lz4)
swapoff /dev/block/zram0 2>/dev/null
echo 1 > /sys/block/zram0/reset
echo lz4 > /sys/block/zram0/comp_algorithm
echo 4294967296 > /sys/block/zram0/disksize
mkswap /dev/block/zram0
swapon /dev/block/zram0
