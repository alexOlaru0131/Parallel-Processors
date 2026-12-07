#!/usr/bin/env python3
"""Exercise the three ESP workers through AXI DMA and verify their SPI echoes.

Each ESP deasserts READY for 300 ms after receiving a frame. The scheduler
chooses the lowest-index ready worker, so the first three frames deliberately
arrive while earlier workers are busy. The follow-up frames read each echo in
priority order by briefly making the preceding worker busy again.
"""

import argparse
import ctypes
import os
import sys
import time


BUFFER_SIZE = 128 * 1024
BUFFER_COUNT = 32
BUFFER_BYTES = BUFFER_SIZE + 16
MAP_BYTES = BUFFER_BYTES * BUFFER_COUNT
STATUS_OFFSET = BUFFER_SIZE
LENGTH_OFFSET = BUFFER_SIZE + 4
FRAME_BYTES = 100
BUFFER_ID = 0
START_XFER = (1 << 30) | (4 << 16) | (ord("a") << 8) | ord("b")
FINISH_XFER = (1 << 30) | (4 << 16) | (ord("a") << 8) | ord("a")
PROT_READ = 1
PROT_WRITE = 2
MAP_SHARED = 1

LIBC = ctypes.CDLL(None, use_errno=True)
LIBC.ioctl.argtypes = [ctypes.c_int, ctypes.c_ulong, ctypes.c_void_p]
LIBC.ioctl.restype = ctypes.c_int
LIBC.mmap.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int, ctypes.c_int, ctypes.c_int, ctypes.c_long]
LIBC.mmap.restype = ctypes.c_void_p
LIBC.munmap.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
LIBC.munmap.restype = ctypes.c_int
MAP_FAILED = ctypes.c_void_p(-1).value


def proxy_ioctl(fd: int, command: int) -> None:
    arg = ctypes.c_int32(BUFFER_ID)
    if LIBC.ioctl(fd, command, ctypes.byref(arg)) < 0:
        error = ctypes.get_errno()
        raise OSError(error, os.strerror(error))


def start_transfer(fd: int, mapping: int, data: bytes) -> None:
    ctypes.memmove(mapping, data, FRAME_BYTES)
    ctypes.c_uint32.from_address(mapping + LENGTH_OFFSET).value = FRAME_BYTES
    proxy_ioctl(fd, START_XFER)


def finish_transfer(fd: int, mapping: int, channel: str) -> bytes:
    proxy_ioctl(fd, FINISH_XFER)
    status = ctypes.c_uint32.from_address(mapping + STATUS_OFFSET).value
    if status != 0:
        raise RuntimeError(f"{channel} DMA Proxy status is {status}")
    return ctypes.string_at(mapping, FRAME_BYTES)


def transfer(tx_fd: int, tx_map: int, rx_fd: int, rx_map: int, data: bytes) -> bytes:
    start_transfer(rx_fd, rx_map, bytes(FRAME_BYTES))
    start_transfer(tx_fd, tx_map, data)
    finish_transfer(tx_fd, tx_map, "MM2S")
    return finish_transfer(rx_fd, rx_map, "S2MM")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tx-device", default="/dev/dma_proxy_tx")
    parser.add_argument("--rx-device", default="/dev/dma_proxy_rx")
    parser.add_argument(
        "--settle-time",
        type=float,
        default=0.35,
        help="wait for the ESPs to finish their 300 ms worker delay",
    )
    args = parser.parse_args()

    missing = [path for path in (args.tx_device, args.rx_device) if not os.path.exists(path)]
    if missing:
        print("DMA Proxy devices not found: " + ", ".join(missing), file=sys.stderr)
        return 2
    if ctypes.sizeof(ctypes.c_void_p) != 4:
        raise RuntimeError("Run this test on the 32-bit Zybo Linux image.")

    tx_fd = os.open(args.tx_device, os.O_RDWR)
    rx_fd = os.open(args.rx_device, os.O_RDWR)
    tx_map = LIBC.mmap(None, MAP_BYTES, PROT_READ | PROT_WRITE, MAP_SHARED, tx_fd, 0)
    rx_map = LIBC.mmap(None, MAP_BYTES, PROT_READ | PROT_WRITE, MAP_SHARED, rx_fd, 0)
    if tx_map == MAP_FAILED or rx_map == MAP_FAILED:
        error = ctypes.get_errno()
        raise OSError(error, os.strerror(error))
    try:
        requests = [bytes((i + worker * 71) & 0xFF for i in range(FRAME_BYTES)) for worker in range(3)]

        # Each completed request makes that ESP busy, letting the next one win.
        for worker, request in enumerate(requests):
            miso = transfer(tx_fd, tx_map, rx_fd, rx_map, request)
            print(f"worker {worker}: request sent; initial MISO ignored ({miso[:4].hex(' ')})")

        time.sleep(args.settle_time)

        response0 = transfer(tx_fd, tx_map, rx_fd, rx_map, bytes(FRAME_BYTES))
        if response0 != requests[0]:
            raise RuntimeError(f"worker 0 echo mismatch: got {response0[:8].hex(' ')}")
        print("worker 0: 100-byte echo OK")

        # Re-arm worker 0's processing pause so priority moves to worker 1.
        transfer(tx_fd, tx_map, rx_fd, rx_map, requests[1])
        response1 = transfer(tx_fd, tx_map, rx_fd, rx_map, bytes(FRAME_BYTES))
        if response1 != requests[1]:
            raise RuntimeError(f"worker 1 echo mismatch: got {response1[:8].hex(' ')}")
        print("worker 1: 100-byte echo OK")

        # Re-arm worker 1's pause while worker 0 remains busy, exposing worker 2.
        transfer(tx_fd, tx_map, rx_fd, rx_map, requests[2])
        response2 = transfer(tx_fd, tx_map, rx_fd, rx_map, bytes(FRAME_BYTES))
        if response2 != requests[2]:
            raise RuntimeError(f"worker 2 echo mismatch: got {response2[:8].hex(' ')}")
        print("worker 2: 100-byte echo OK")
        print("All three SPI worker echoes match.")
        return 0
    finally:
        LIBC.munmap(tx_map, MAP_BYTES)
        LIBC.munmap(rx_map, MAP_BYTES)
        os.close(tx_fd)
        os.close(rx_fd)


if __name__ == "__main__":
    raise SystemExit(main())
