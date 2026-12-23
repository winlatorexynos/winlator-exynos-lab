for bdi in /sys/class/bdi/*/read_ahead_kb; do
    chmod 644 "$bdi" 2>/dev/null
    echo 10240 > "$bdi"
    chmod 444 "$bdi" 2>/dev/null
done
