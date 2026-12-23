su -c "
echo '-20 -16 -6' > /sys/class/mdnie/mdnie/whiteRGB
dumpsys deviceidle disable

cat << 'EOF' > /data/adb/service.d/custom_system_tweaks.sh
#!/system/bin/sh
sleep 15
echo '-20 -16 -6' > /sys/class/mdnie/mdnie/whiteRGB
dumpsys deviceidle disable
EOF

chmod +x /data/adb/service.d/custom_system_tweaks.sh
"
