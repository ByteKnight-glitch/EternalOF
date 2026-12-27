# OrangeFox Device Tree for Samsung Galaxy Note 10+ 5G (Korea) (d2xks)

OrangeFox Recovery (`fox_12.1`) device tree for the Samsung Galaxy Note 10+ 5G (Korea) Exynos 9825 (`d2xks`) with dynamic partitions support (LineageOS / AOSP).

## How to build

### Option 1: GitHub Actions (Recommended)
1. Go to the **Actions** tab in this repository.
2. Select **Build OrangeFox Recovery (d2xks)** and click **Run workflow**.
3. Download the generated `recovery.img`, `OrangeFox-*.zip`, and Odin-flashable `OrangeFox-d2xks-odin.tar` from the workflow artifacts (or enable **Create GitHub Release**).

### Option 2: Local build
1. Sync OrangeFox `fox_12.1` using the official [OrangeFox sync script](https://wiki.orangefox.tech/dev/building):

```bash
mkdir -p ~/OrangeFox_sync
cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
```

2. Clone this device tree into `device/samsung/d2xks`:

```bash
cd ~/fox_12.1
git clone https://github.com/ByteKnight-glitch/EternalOF.git -b d2xks device/samsung/d2xks
```

3. Build:

```bash
export FOX_BUILD_DEVICE=d2xks
source build/envsetup.sh
lunch twrp_d2s-eng
mka adbd recoveryimage
```

The outputs (`recovery.img` and `OrangeFox-*.zip`) will be generated in `out/target/product/d2xks/`.

## Attribution
This device tree is based on the Eternity TWRP / ExtremeXT tree and the TWRP & OrangeFox Open Source Projects, adapted for the Samsung Galaxy Note 10+ 5G (Korea) (`d2xks`).

## Copyright

```
#
# Copyright (C) 2024-2026 The OrangeFox Recovery Project
# Portions Copyright (C) 2024 The TWRP Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
```
