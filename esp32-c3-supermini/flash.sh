#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

TARGET="riscv32imc-esp-espidf"
RUST_TOOLCHAIN="${ESP_RUST_TOOLCHAIN:-nightly-2026-10-19}"
ELF="target/${TARGET}/release/esp32-c3-supermini"
PORT="${1:-${ESP_PORT:-}}"

if ! command -v cargo >/dev/null 2>&1; then
    echo "cargo is not installed; install the Rust ESP-IDF toolchain first." >&2
    exit 1
fi
if ! command -v espflash >/dev/null 2>&1; then
    echo "espflash is not installed. Install with: cargo install espflash --locked" >&2
    exit 1
fi
if ! command -v ldproxy >/dev/null 2>&1; then
    echo "ldproxy is not installed. Install with: cargo install ldproxy --locked" >&2
    exit 1
fi

if ! rustup run "$RUST_TOOLCHAIN" rustc --version >/dev/null 2>&1; then
    rustup toolchain install "$RUST_TOOLCHAIN" --component rust-src
elif ! rustup component list --toolchain "$RUST_TOOLCHAIN" --installed | grep -q '^rust-src$'; then
    rustup component add rust-src --toolchain "$RUST_TOOLCHAIN"
fi

CARGO_TARGET_RISCV32IMC_ESP_ESPIDF_LINKER=ldproxy \
    cargo +"$RUST_TOOLCHAIN" -Z build-std=std,panic_abort \
    build --release --target "$TARGET"

FLASH_ARGS=(flash --chip esp32c3 --monitor)
if [[ -n "$PORT" ]]; then
    FLASH_ARGS+=(--port "$PORT")
fi

espflash "${FLASH_ARGS[@]}" "$ELF"
