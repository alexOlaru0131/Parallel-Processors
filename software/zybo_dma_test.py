#!/usr/bin/env python3
"""100-byte request + delayed 100-byte echo using Xilinx DMA Proxy devices.

The current Zybo image has DMAengine channels but no DMA Proxy character devices.
The script checks for those devices and exits with an explanation if they are absent.
"""

import argparse
import fcntl
import mmap
import os
import struct
import sys
import time
from typing import Optional


BUFFER_SIZE = 128 * 1024
BUFFER_COUNT = 32
BUFFER_BYTES = BUFFER_SIZE + 4 * 4  # data[128 KiB], status, length, two padding words
MAP_BYTES = BUFFER_BYTES * BUFFER_COUNT
STATUS_OFFSET = BUFFER_SIZE
LENGTH_OFFSET = BUFFER_SIZE + 4
FRAME_BYTES = 100
BUFFER_ID = 0


def iow(type_char: str, number_char: str, arg_size: int) -> int:
    # Linux generic _IOC encoding: _IOW(type, nr, arg).
    return (1 << 30) | (arg_size << 16) | (ord(type_char) << 8) | ord(number_char)


def proxy_ioctl(fd: int, command: int) -> None:
    arg = bytearray(struct.pack("=i", BUFFER_ID))
    fcntl.ioctl(fd, command, arg, True)


def start_transfer(fd: int, mapping: mmap.mmap, data: Optional[bytes]) -> None:
    if data is not None:
        mapping[:FRAME_BYTES] = data
    else:
        mapping[:FRAME_BYTES] = bytes(FRAME_BYTES)
    struct.pack_into("=I", mapping, LENGTH_OFFSET, FRAME_BYTES)
    proxy_ioctl(fd, START_XFER)


def finish_transfer(fd: int, mapping: mmap.mmap, channel: str) -> bytes:
    proxy_ioctl(fd, FINISH_XFER)
    status = struct.unpack_from("=I", mapping, STATUS_OFFSET)[0]
    if status != 0:  # PROXY_NO_ERROR in Xilinx dma-proxy.h
        raise RuntimeError(f"{channel} DMA Proxy status is {status}")
    return bytes(mapping[:FRAME_BYTES])


def transfer(tx_fd: int, tx_map: mmap.mmap, rx_fd: int, rx_map: mmap.mmap, data: bytes):
    # Arm S2MM first so it is ready before the SPI master starts producing MISO bytes.
    start_transfer(rx_fd, rx_map, None)
    start_transfer(tx_fd, tx_map, data)
    finish_transfer(tx_fd, tx_map, "MM2S")
    return finish_transfer(rx_fd, rx_map, "S2MM")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tx-device", default="/dev/dma_proxy_tx")
    parser.add_argument("--rx-device", default="/dev/dma_proxy_rx")
    parser.add_argument(
        "--processing-delay",
        type=float,
        default=0.5,
        help="seconds to wait between request and response (default: 0.5)",
    )
    args = parser.parse_args()

    missing = [path for path in (args.tx_device, args.rx_device) if not os.path.exists(path)]
    if missing:
        print("DMA Proxy devices not found: " + ", ".join(missing), file=sys.stderr)
        print(
            "This PetaLinux image currently exposes the AXI DMA through DMAengine only. "
            "It needs the Xilinx DMA Proxy kernel driver and its device-tree node before "
            "this Python script can access the DMA safely.",
            file=sys.stderr,
        )
        return 2

    # The DMA Proxy UAPI encodes sizeof(int32_t *), which is 4 on Zybo's 32-bit Linux.
    pointer_size = struct.calcsize("P")
    if pointer_size != 4:
        raise RuntimeError("Run this script on the 32-bit Zybo Linux image (32-bit pointers).")
    global START_XFER, FINISH_XFER
    START_XFER = iow("a", "b", pointer_size)
    FINISH_XFER = iow("a", "a", pointer_size)

    tx_fd = os.open(args.tx_device, os.O_RDWR)
    rx_fd = os.open(args.rx_device, os.O_RDWR)
    tx_map = mmap.mmap(tx_fd, MAP_BYTES, flags=mmap.MAP_SHARED, prot=mmap.PROT_READ | mmap.PROT_WRITE)
    rx_map = mmap.mmap(rx_fd, MAP_BYTES, flags=mmap.MAP_SHARED, prot=mmap.PROT_READ | mmap.PROT_WRITE)
    try:
        request = bytes(range(FRAME_BYTES))
        first_miso = transfer(tx_fd, tx_map, rx_fd, rx_map, request)
        print(f"Request sent: {len(request)} bytes")
        print(f"MISO during request (ignored): {first_miso.hex(' ')}")

        time.sleep(args.processing_delay)

        # A second 100-byte DMA task supplies clocks while the ESP shifts out its reply.
        response = transfer(tx_fd, tx_map, rx_fd, rx_map, bytes(FRAME_BYTES))
        print(f"Response received: {len(response)} bytes")
        print(response.hex(" "))
        if response != request:
            print("Echo mismatch", file=sys.stderr)
            return 1
        print("100-byte echo matches")
        return 0
    finally:
        tx_map.close()
        rx_map.close()
        os.close(tx_fd)
        os.close(rx_fd)


if __name__ == "__main__":
    raise SystemExit(main())
