su << 'EOF'
device_config put activity_manager max_phantom_processes 2147483647
settings put global settings_enable_monitor_phantom_procs false

echo disabled > /sys/class/thermal/thermal_zone0/mode 2>/dev/null
echo disabled > /sys/class/thermal/thermal_zone1/mode 2>/dev/null
echo disabled > /sys/class/thermal/thermal_zone2/mode 2>/dev/null

pkill -STOP -f "android.hardware.thermal" 2>/dev/null

cat << 'BOOT' > /data/adb/service.d/disable_throttling.sh
#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 3
done
sleep 5

device_config put activity_manager max_phantom_processes 2147483647
settings put global settings_enable_monitor_phantom_procs false

echo disabled > /sys/class/thermal/thermal_zone0/mode 2>/dev/null
echo disabled > /sys/class/thermal/thermal_zone1/mode 2>/dev/null
echo disabled > /sys/class/thermal/thermal_zone2/mode 2>/dev/null

pkill -STOP -f "android.hardware.thermal" 2>/dev/null
BOOT

chmod 755 /data/adb/service.d/disable_throttling.sh
EOF
