# EternalOF — OrangeFox Recovery for Samsung Galaxy Note 10 Series (Exynos 9825)

OrangeFox Recovery (`fox_12.1`) device trees for the Samsung Galaxy Note 10 series (Exynos 9825), supporting physical `ext4` and `erofs` partitions.

## Supported Devices

Each model has its own branch containing its device-specific kernel, DTBO, and screen configuration:

| Codename / Branch | Model | Device |
| --- | --- | --- |
| `d1` | SM-N970F | Samsung Galaxy Note 10 |
| `d1xks` | SM-N971N | Samsung Galaxy Note 10 5G (Korea) |
| `d2s` *(default)* | SM-N975F | Samsung Galaxy Note 10+ |
| `d2x` | SM-N976B | Samsung Galaxy Note 10+ 5G (Global) |
| `d2xks` | SM-N976N | Samsung Galaxy Note 10+ 5G (Korea) |

## How to build

### Option 1: GitHub Actions (Recommended)
The workflow builds **every supported Note 10 model** (`d1`, `d1xks`, `d2s`, `d2x`, `d2xks`) automatically from their respective branches:

- **Automatic builds:** Pushing to `d2s` builds all 5 models and uploads their artifacts. Pushing a version tag (e.g. `v1.0.0`) builds all 5 models and publishes them together in a single **GitHub Release**.
- **Manual builds:** Go to the **Actions** tab, select **Build OrangeFox Recovery (Note 10 Series)**, click **Run workflow**, and choose `all` (or a specific device), the OrangeFox branch (`12.1` or `11.0`), and whether to publish a GitHub Release.

Each device produces:
- `EternalOF-<device>-recovery.img`
- `EternalOF-<device>-odin.tar` (Odin-flashable)
- `OrangeFox-*.zip` (recovery-flashable)

### Option 2: Local build
1. Sync OrangeFox `fox_12.1` using the official [OrangeFox sync script](https://wiki.orangefox.tech/dev/building):

```bash
mkdir -p ~/OrangeFox_sync
cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
```

2. Clone the target device branch (`d1`, `d1xks`, `d2s`, `d2x`, or `d2xks`) into `device/samsung/<device>`:

```bash
export DEVICE=d2s
cd ~/fox_12.1
git clone https://github.com/ByteKnight-glitch/EternalOF.git -b "$DEVICE" "device/samsung/$DEVICE"
```

3. Build:

```bash
export FOX_BUILD_DEVICE="$DEVICE"
source build/envsetup.sh
lunch "twrp_${DEVICE}-eng"
mka adbd recoveryimage
```

The outputs (`recovery.img` and `OrangeFox-*.zip`) will be generated in `out/target/product/$DEVICE/`.

## Credits & Attribution
- **[ocin4ever](https://github.com/ocin4ever)** — for the original Eternity TWRP recovery base tree that this OrangeFox port is built on.
- **ExtremeXT**, **The TWRP Open Source Project**, and **The OrangeFox Recovery Project** — for the upstream recovery sources and tools.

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
