# p4note-cpufreq

Настройка CPU/GPU и эксперименты с DTB для Samsung Galaxy Note 10.1 (p4note,
Exynos 4412) на postmarketOS / mainline Linux 7.3.8.

- `p4note-cpufreq.sh` + `.service` — CPU `boost=1`, максимум 1.7 ГГц; GPU
  `simple_ondemand`, 440 МГц, polling 20 мс (governor CPU управляется PPD/tuned).
- `dts/` — декомпилированные DTB-варианты 7.3.8 (`oc18`, `cam`, `nothrottle`),
  оставшиеся от проверки OPP и драйвера камеры FIMC-IS.
- `59-p4note-fimc-nov4lid.rules`, `p4note-camera-blacklist.conf` — udev/modprobe
  обходные правила из исследования камеры.

Бинарные `.dtb` и `exynos-fimc-is.ko.zst` не входят — собираются из дерева ядра
(`p4note-kernel`). Камера FIMC-IS пока не работает (зависает init прошивки).

Лицензия: MIT.
