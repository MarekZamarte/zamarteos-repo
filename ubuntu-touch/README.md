# ZamarteOS Ubuntu FP4

This branch is the separate Ubuntu Touch/Lomiri variant for Fairphone 4.

## Safety boundary

- Base device port: UBports Fairphone 4, Halium 11.
- Keep the existing Ubuntu Touch device port, kernel, vendor blobs, modem, audio routing, VoLTE and OTA mechanism unchanged.
- Do not flash boot, vendor, modem, dtbo, recovery or userdata as part of this project.
- ZamarteOS customizations are delivered first as confined Click applications. They must be removable through the normal Ubuntu Touch app management flow.
- The existing Arch/Hyprland/Moarchy branches are unrelated and must not be merged into this branch.

## Build stages

1. Build and review the first native Lomiri Click app for arm64 / Ubuntu Touch 24.04.
2. Test the Click package on the already-running FP4 without replacing system components.
3. Add further ZamarteOS applications and visual identity as separately installable packages.
4. Only consider a complete system image after an explicit audit of the UBports FP4 device source and OTA/recovery layout.

## Upstream device source

- UBports FP4 port: https://gitlab.com/ubports/porting/reference-device-ports/android11/fairphone-4/fairphone-fp4
- Device page: https://devices.ubuntu-touch.io/device/fp4/
- Current target framework for the app build: `ubuntu-touch-24.04-1.x`.

This repository does not yet contain a complete Ubuntu Touch system-image build tree. A Click package build is not represented as a bootable OS image.

CI trigger marker: first isolated Click package build.
