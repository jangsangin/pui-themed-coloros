#!/system/bin/sh
# 卸载清理：壁纸 + 萌娘 AI 图标
#
# 图标说明：模块往 /data/oplus/uxicons/<包名>/ 写过 PNG（那是 ColorOS 的图标缓存，
# 不在模块目录里，卸载模块不会自动清掉）。这里：
#   1) 有备份的（安装时系统原有的图标）先还原；
#   2) 没有备份的，删除我们写进去的文件，系统会回落到应用自带图标。
DST="/data/oplus/uxicons"
BAK=/data/adb/pui_theme/uxicons_backup
SRC="${0%/*}/moeicons/uxicons"

# 1) 还原备份
if [ -d "$BAK" ]; then
    for d in "$BAK"/*; do
        [ -d "$d" ] || continue
        pkg=${d##*/}
        for f in "$d"/*; do
            [ -f "$f" ] || continue
            out="$DST/$pkg/${f##*/}"
            [ -d "$DST/$pkg" ] || continue
            cat "$f" > "$out" 2>/dev/null
        done
    done
fi

# 2) 删除没有备份的（我们写进去的）文件
if [ -d "$SRC" ]; then
    for d in "$SRC"/*; do
        [ -d "$d" ] || continue
        pkg=${d##*/}
        for f in "$d"/*; do
            [ -f "$f" ] || continue
            name=${f##*/}
            out="$DST/$pkg/$name"
            [ -f "$out" ] || continue
            # 已经有备份的走还原流程
            [ -f "$BAK/$pkg/$name" ] && continue
            # 只删「仍然是我们写的那份」（尺寸一致），系统自己重新生成的不动
            [ "$(stat -c %s "$out" 2>/dev/null)" = "$(stat -c %s "$f" 2>/dev/null)" ] || continue
            rm -f "$out" 2>/dev/null
        done
    done
fi

# 3) 壁纸挂载与缓存
umount /my_product/decouping_wallpaper/common/wallpaper_group/00_ColorOS15/ColorOS1506.mp4 2>/dev/null
rm -rf /data/adb/pui_theme
