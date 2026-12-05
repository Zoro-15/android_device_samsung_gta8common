# Android device tree for samsung SM-X205 (gta8) SM-X207 (gta8tur)

## Build Instructions (CloverOS)

1. Initialize the CloverOS source tree (shallow clone with `--depth=1`):

```bash
repo init -u https://github.com/The-Clover-Project/manifest.git -b 17 --git-lfs --depth=1
```

2. Add the local manifest for Galaxy Tab A8 (`gta8` / `gta8wifi`):

```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/Zoro-15/android_device_samsung_gta8wifi/LineageOS-24/gta8.xml -o .repo/local_manifests/gta8.xml
```

3. Sync the CloverOS source along with the device and kernel repositories:

```bash
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune -j$(nproc --all)
```

4. Set up the build environment, select the target, and start the build:

```bash
source build/envsetup.sh
lunch clover_gta8-cp2a-userdebug
m clover
```

```
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
How-to compile it:

git clone https://github.com/ismail-demirbas/android_device_samsung_gta8common.git device/samsung/gta8

.extract-files.py "directory where vendor is located"

make your changes and compile

```
