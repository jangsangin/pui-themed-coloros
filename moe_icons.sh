#!/system/bin/sh
# 萌娘 AI 图标写入器（合并自「萌娘AI图标补全模块」）
# 用法：sh moe_icons.sh        正常写入
#       sh moe_icons.sh --check 只检查是否有文件被系统覆盖（有则返回 1）
#
# 说明：
#   1) 不要用 mount --bind 覆盖 /data/oplus/uxicons/<包名>：该目录归 com.oplus.uxdesign
#      管理，带 per-app SELinux 类别，bind 模块目录还会把模块目录钉住（EBUSY）。
#   2) 目标目录不存在时，按“模板目录”的属性新建：属主/权限/SELinux 标签全部照抄。
MODDIR=${0%/*}
SRC="$MODDIR/moeicons/uxicons"
DST="/data/oplus/uxicons"
LOG=/data/local/tmp/pui_theme.log
CHECK_ONLY=0
[ "$1" = "--check" ] && CHECK_ONLY=1

[ -d "$SRC" ] || exit 0

# 拿一个现成的图标目录当模板
REF=""
for r in "$DST"/*; do
    if [ -d "$r" ]; then REF="$r"; break; fi
done
if [ -n "$REF" ]; then
    REF_OWN=$(stat -c '%u:%g' "$REF" 2>/dev/null)
    REF_MOD=$(stat -c '%a' "$REF" 2>/dev/null)
else
    REF_OWN="10302:10302"   # com.oplus.uxdesign
    REF_MOD="777"
fi

changed=0
for d in "$SRC"/*; do
    [ -d "$d" ] || continue
    pkg=${d##*/}
    tgt="$DST/$pkg"

    if [ "$CHECK_ONLY" = "1" ]; then
        for f in "$d"/*; do
            [ -f "$f" ] || continue
            out="$tgt/${f##*/}"
            if [ ! -f "$out" ] || [ "$(stat -c %s "$out" 2>/dev/null)" != "$(stat -c %s "$f" 2>/dev/null)" ]; then
                changed=$((changed + 1))
            fi
        done
        continue
    fi

    if [ ! -d "$tgt" ]; then
        if ! mkdir -p "$tgt"; then
            echo "图标目录创建失败: $pkg" >> "$LOG"
            continue
        fi
        chown "$REF_OWN" "$tgt" 2>/dev/null
        chmod "$REF_MOD" "$tgt" 2>/dev/null
        if [ -n "$REF" ]; then
            chcon --reference="$REF" "$tgt" 2>/dev/null
        else
            chcon u:object_r:uxicons_data_file:s0 "$tgt" 2>/dev/null
        fi
    fi

    n=0
    for f in "$d"/*; do
        [ -f "$f" ] || continue
        name=${f##*/}
        out="$tgt/$name"
        if [ -f "$out" ]; then
            # 原地覆盖：inode 不变，属主和 SELinux 标签原样保留
            cat "$f" > "$out" 2>/dev/null && n=$((n + 1))
        else
            if cp -f "$f" "$out" 2>/dev/null; then
                chown "$REF_OWN" "$out" 2>/dev/null
                chmod 0644 "$out" 2>/dev/null
                chcon --reference="$tgt" "$out" 2>/dev/null
                n=$((n + 1))
            fi
        fi
    done
    echo "图标完成 $pkg: $n 个文件" >> "$LOG"
done

if [ "$CHECK_ONLY" = "1" ]; then
    [ "$changed" -gt 0 ] && exit 1
    exit 0
fi
exit 0
