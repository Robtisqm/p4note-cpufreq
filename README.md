# p4note-cpufreq

CPU/GPU tuning and device-tree experiments for Samsung Galaxy Note 10.1
(`p4note`, Exynos 4412) on postmarketOS / mainline Linux 7.3.8.

- `p4note-cpufreq.sh` + `.service` — sets CPU `boost=1`, max 1.7 GHz and pins
  GPU devfreq to 440 MHz with `simple_ondemand` (20 ms polling). CPU governor is
  managed by PPD/tuned (`performance`).
- `dts/` — decompiled DTB experiments for 7.3.8 (`oc18`, `cam`, `nothrottle`)
  used while testing CPU/GPU OPP and the FIMC-IS camera driver.
- `59-p4note-fimc-nov4lid.rules`, `p4note-camera-blacklist.conf` — udev/modprobe
  workarounds from the camera investigation.

`exynos-fimc-is.ko.zst` and compiled `.dtb` files are not included — build them
from the kernel tree (`p4note-kernel`). The FIMC-IS camera does not work yet
(firmware init hangs); these files are kept as experimental references.

## License

MIT — see [LICENSE](LICENSE).
