# Winlator Exynos Lab (SM-A205F)

Reproducible tuning notes, root helper scripts, and integrity manifests for **Samsung Galaxy A20 (`SM-A205F`)** running **Exynos 7884 / Mali-G71**.

## Baseline Environment
- **Bootloader / Binary:** `A205FXXSBCWC5`
- **OS:** ArrowOS 12.1 (GApps-free, `F2FS`)
- **Vendor State:** Wiped / custom-tuned baseline (test builds assume this state; verify compatibility before flashing)
- **Kernel & Tuning:** Eureka-based kernel tuning, `hKtweaks`, `zram0` configured to `4096 MB` with `lz4`

## Repository Layout
- `README.md` — Environment baseline, scope, and verification workflow
- `SHA256SUMS` — Checksums for external mirror kits (large archives are hosted outside Git)
- `scripts/` — Root `Termux` / `sysfs` helpers (all scripts standardized to `.sh`):
  - `scripts/zram_lz4_4g.sh` — Baseline `zram0` setup (`4096 MB`, `lz4`)
  - `scripts/set_read_ahead.sh` — Block device read-ahead tuning
  - `scripts/disable_throttling.sh` — Short-term thermal/throttling test helper (use with active cooling)
  - `scripts/custom_system_tweaks.sh` — Experimental `sysfs` / runtime adjustments
- `benchmarks/` — Frametime logs and Winlator container notes (planned)

## Safety & Prerequisites
- Root access in `Termux` is required for scripts under `scripts/`.
- Treat `disable_throttling.sh` and `custom_system_tweaks.sh` as test-only; avoid sustained uncooled runs on `SM-A205F`.
- Keep a Nandroid / partition backup before altering `sysfs`, swap, or mount parameters.

## Integrity Verification
Always verify external archives before flashing or extracting:

```bash
sha256sum -c SHA256SUMS
