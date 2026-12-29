#!/bin/sh
# p4note: CPU max 1.7 GHz (OC) + GPU devfreq.
# CPU governor/power profile is managed by PPD/tuned (currently performance).
# GPU pinned at 440 MHz for smooth Phosh UI.
CPU=/sys/devices/system/cpu/cpufreq/policy0
for i in $(seq 1 30); do
    [ -w "$CPU/scaling_max_freq" ] && [ -w /sys/devices/system/cpu/cpufreq/boost ] && break
    sleep 1
done
echo 1 > /sys/devices/system/cpu/cpufreq/boost 2>/dev/null
echo 1700000 > "$CPU/scaling_max_freq" 2>/dev/null
GPU=/sys/class/devfreq/13000000.gpu
for i in $(seq 1 30); do
    [ -w "$GPU/min_freq" ] && break
    sleep 1
done
echo simple_ondemand > "$GPU/governor" 2>/dev/null
echo 440000000 > "$GPU/min_freq" 2>/dev/null
echo 20 > "$GPU/polling_interval" 2>/dev/null
exit 0
