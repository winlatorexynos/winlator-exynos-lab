# Winlator Exynos Lab (SM-A205F)

Reproducible tuning notes, scripts, and integrity manifests for **Samsung Galaxy A20 (`SM-A205F`)** running **Exynos 7884 / Mali-G71**.

## Baseline Environment
- **Bootloader / Binary:** `A205FXXSBCWC5`
- **OS:** ArrowOS 12.1 (GApps-free, `F2FS`)
- **Vendor State:** Wiped / custom-tuned baseline (verify compatibility before flashing)
- **Kernel & Tuning:** Eureka-based kernel tuning, `hKtweaks`, `zram0` configured to `4096 MB` with `lz4`

## Repository Layout
- `README.md` — Environment baseline, rules, and verification workflow
- `SHA256SUMS` — Checksums for external mirror kits (large archives are hosted outside Git)
- `scripts/` — Termux / `sysfs` helper scripts and profiles
- `benchmarks/` — Frametime logs and Winlator container notes

## Integrity Verification
Always verify external archives before flashing or extracting:

```bash
sha256sum -c SHA256SUMS
