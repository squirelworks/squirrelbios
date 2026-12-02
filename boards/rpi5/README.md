# Raspberry Pi 5 port research

The Raspberry Pi 5 uses BCM2712 and Cortex-A76. Retain the stock EEPROM bootloader for an initial SquirrelBIOS payload. Its FAT boot partition uses `config.txt`, and the default 64-bit image selection prefers `kernel_2712.img` with `kernel8.img` as a fallback. An explicit image selection can keep the experiment separate from the stock Linux image. [Raspberry Pi boot configuration](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [Kernel image selection](https://www.raspberrypi.com/documentation/computers/linux_kernel.html)

## Port boundary

The [Pi 4 implementation](../rpi4/README.md) is a reference for the AArch64 entry and UEFI handoff. Before creating a Pi 5 configuration, establish the EEPROM payload entry state and device-tree handoff, then verify the board's console, memory reservations, and SD controller against a BCM2712 device tree. Board-specific initialization needs evidence from the Pi 5 platform.

## Acceptance

Upstream QEMU documents Raspberry Pi models through `raspi4b`. Existing AArch64 and Pi 4 QEMU checks cover shared code. Pi 5 platform acceptance needs a Pi 5 model or a board. The first platform check should capture a serial transcript showing payload entry, the board device tree and memory map, then a successful handoff to a minimal EFI application. [QEMU Raspberry Pi models](https://www.qemu.org/docs/master/system/arm/raspi.html)
