#!/system/bin/sh
# PUI Theme For ColorOS 17 —— 开机后的萌娘 AI 图标看门狗
#
# 背景：/data/oplus/uxicons 是 com.oplus.uxdesign 的图标缓存。
# post-fs-data 阶段写进去的 rec_* 图标，会在系统/桌面真正加载图标时
# 被 uxdesign 重新生成（覆盖回应用自带图标）。所以这里：
#   1) 等 boot_completed 后补写一次；
#   2) 之后每 5 分钟比对文件大小，发现被覆盖就再写一次。
MODDIR=${0%/*}
LOG=/data/local/tmp/pui_theme.log

i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 150 ]; do
    sleep 2
    i=$((i + 1))
done

# 等桌面把图标加载完，再补写
sleep 15
sh "$MODDIR/moe_icons.sh"

while true; do
    sleep 300
    if ! sh "$MODDIR/moe_icons.sh" --check; then
        echo "图标被系统覆盖，重新写入 $(date '+%F %T')" >> "$LOG"
        sh "$MODDIR/moe_icons.sh"
    fi
done
