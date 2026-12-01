#!/system/bin/sh
while read -r mod; do
    case "$mod" in
        ""|\#*) continue ;;
    esac
    if [ -f "/lib/modules/$mod" ]; then
        insmod "/lib/modules/$mod" 2>/dev/null
    fi
done < /lib/modules/modules.load.recovery
