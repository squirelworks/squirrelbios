# Firmware CI routing

The [full workflow](../.github/workflows/make-test.yml) runs on pushes, PRs, merge-group requests and manual dispatch. PR concurrency cancels only superseded runs for the same PR. Keep the full gate while developing targeted execution.

## Platform entry points

Platform builds can run independently. The named emulator cases currently run inside `make test`; a targeted runner must also build the corresponding test fixtures.

- `x86/` and `configs/x86-pc/`: `make x86`, then `x86-boot` and `x86-osload` in QEMU i386.
- `x86_64/` and `configs/x86_64-uefi/`: `make x86_64`, then `x86_64-uefi` on q35 and `x86_64-uefi-pc` on PC.
- `arm/` and AArch64 configs: `make arm arm-uefi`, then `arm-boot` and `aarch64-uefi` on QEMU virt. The Pi 4 SD smoke also needs a QEMU binary with `raspi4b`.
- `riscv/` and RISC-V configs: `make riscv riscv-uefi`, then `riscv-boot` and `riscv64-uefi` on QEMU virt.

A future selector should combine all affected platform checks and run the full suite on shared firmware, build-system changes, unknown paths, incomplete diffs or selector errors. Verify equivalent required checks and merge-queue enforcement before replacing any existing trigger. Keep full integration and release checks.
