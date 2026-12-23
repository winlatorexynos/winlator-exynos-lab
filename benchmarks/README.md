# Benchmarks — SM-A205F (Exynos 7884 / Mali-G71)

Baseline environment: **Binary `A205FXXSBCWC5`**, **ArrowOS 12.1** (GApps-free, `F2FS`), `zram0` = `4096 MB` (`lz4`).

| Game / Build | Resolution & Preset | Scripts / Kernel | FPS / Notes | Cooling |
| :--- | :--- | :--- | :--- | :--- |
| Need for Speed: Most Wanted (2005) (`Winlator 11.2`) | 1280x720 Max | `zram_lz4_4g.sh` | >15 FPS (stable) | Active cooler (MEMO CX08) |
| Need for Speed: ProStreet (v1.0) | high | `zram_lz4_4g.sh` | 30–50 FPS (baseline) | Add note |
| Need for Speed: Carbon (`Winlator-Ludashi`) | 1280x720 Max | `zram_lz4_4g.sh` | Fill measured FPS | Add note |
| Need for Speed: Shift | 854x480 High | `zram_lz4_4g.sh` | ~15 FPS | Add note |
