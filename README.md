# Parallel-Processors

### SDK

```bash
cd "$HOME/Parallel-Processors"
(
    cd zybo-spi &&
    source "$HOME/opt/petalinux/2025.2/settings.sh" &&
    petalinux-build --sdk &&
    petalinux-package sysroot
)
```

### compile and run

```bash
cd "$HOME/Parallel-Processors"
(
    source zybo-spi/images/linux/sdk/environment-setup-* &&
    rustup target add armv7-unknown-linux-gnueabihf &&
    CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABIHF_LINKER="${TARGET_PREFIX}gcc" \
    CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABIHF_RUSTFLAGS="-C link-arg=--sysroot=$SDKTARGETSYSROOT -C link-arg=-mcpu=cortex-a9 -C link-arg=-mfpu=neon -C link-arg=-mfloat-abi=hard" \
    cargo build --release --target armv7-unknown-linux-gnueabihf --manifest-path software/Cargo.toml
)

read -rp 'Adresa IP a plăcii Zybo: ' zybo_ip
scp software/target/armv7-unknown-linux-gnueabihf/release/software "petalinux@$zybo_ip:/home/petalinux/"
ssh -t "petalinux@$zybo_ip" 'ls -l /dev/dma_proxy_tx /dev/dma_proxy_rx && sudo /home/petalinux/software'
```

### esp test

```bash
cd "$HOME/Parallel-Processors"
read -rp 'Adresa IP a plăcii Zybo: ' zybo_ip
scp software/zybo_dma_multichannel_test.py "petalinux@$zybo_ip:/home/petalinux/"
ssh -t "petalinux@$zybo_ip" 'ls -l /dev/dma_proxy_tx /dev/dma_proxy_rx && sudo python3 /home/petalinux/zybo_dma_multichannel_test.py'
```

## esp flash

```bash
cd "$HOME/Parallel-Processors/esp32-c3-supermini"
command -v ldproxy >/dev/null || cargo install ldproxy --locked
command -v espflash >/dev/null || cargo install espflash --locked
./flash.sh
```
### import xsa and bitstream

```bash
cd "$HOME/Parallel-Processors/zybo-spi"
source "$HOME/opt/petalinux/2025.2/settings.sh"
xsa="$PWD/../fpga/zybo_spi.xsa"
if test -s "$xsa"; then
    (
        set -e
        stamp=$(date +%Y%m%d-%H%M%S)
        if test -f build/tmp/saved_tmpdir && test "$(cat build/tmp/saved_tmpdir)" != "$PWD/build/tmp"; then
            mv -T -- build/tmp "build/tmp.before-relocation.$stamp"
        fi
        if test -f build/conf/bblayers.conf && ! rg -Fxq "SDKBASEMETAPATH = \"$PWD/components/yocto\"" build/conf/bblayers.conf; then
            mv -T -- build/conf "build/conf.before-relocation.$stamp"
        fi
        for setup in components/yocto/environment-setup-*; do
            if test -f "$setup" && ! rg -Fq "$PWD/components/yocto/" "$setup"; then
                mv -T -- components/yocto "components/yocto.before-relocation.$stamp"
                break
            fi
        done
        petalinux-config --get-hw-description "$xsa" --silentconfig
    )
else
    printf 'XSA lipsă: %s\n' "$xsa" >&2
fi
```

### build petalinux and boot.bin

```bash
cd "$HOME/Parallel-Processors/zybo-spi"
source "$HOME/opt/petalinux/2025.2/settings.sh"
xsa="$PWD/project-spec/hw-description/system.xsa"
bit_entry=$(unzip -Z1 "$xsa" | awk '/\.bit$/ && !found { print; found = 1 }')
test -n "$bit_entry" &&
    petalinux-build &&
    unzip -p "$xsa" "$bit_entry" > images/linux/system.bit.new &&
    mv -- images/linux/system.bit.new images/linux/system.bit &&
    petalinux-package --force boot --u-boot --fpga images/linux/system.bit
```

### move to sd

```bash
cd "$HOME/Parallel-Processors/zybo-spi"
lsblk -o NAME,TRAN,RM,FSTYPE,SIZE,MOUNTPOINTS
read -rp 'Partiția FAT32 a cardului SD (/dev/...): ' sd_part
if test "$(lsblk -dnro FSTYPE "$sd_part")" = vfat; then
    if ! findmnt -rn -S "$sd_part" >/dev/null; then
        udisksctl mount -b "$sd_part"
    fi
    sd_mnt=$(findmnt -rn -S "$sd_part" -o TARGET)
    test -d "$sd_mnt" &&
        cp -v images/linux/{BOOT.BIN,image.ub,boot.scr,system.dtb} "$sd_mnt/" &&
        sync &&
        udisksctl unmount -b "$sd_part"
fi
```
