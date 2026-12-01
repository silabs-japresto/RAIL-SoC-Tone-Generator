#!/usr/bin/env python3
"""End-to-end check of the channel scanner using the tone generator.

Connects to both kits at once:
  * the tone generator (this project), which takes commands on its VCOM port;
  * the channel scanner (bt_soc_channel_scan_freertos), which prints CHSCAN
    report lines on its VCOM port.

For each test step it sends a tone-generator command, collects scanner
reports for a few seconds, and prints the per-channel max dBm and busy %. It
then checks that the expected channels light up.

Example:
    python3 scan_validation.py --scanner /dev/cu.usbmodem0004403265481 \\
                               --generator /dev/cu.usbmodem0004403477521
"""

from __future__ import annotations

import argparse
import statistics
import sys
import time

import serial

# (label, command, RF channels expected to be busy)
DEFAULT_STEPS = [
    ("off", "stop", []),
    ("CW tone on RF 30", "tone 30", [30]),
    ("PN9 on BLE 5 (RF 6)", "pn9 b5", [6]),
    ("Wi-Fi channel 11 imitation", "wifi 11", list(range(26, 35))),
]


def send(gen: serial.Serial, command: str) -> list[str]:
    gen.reset_input_buffer()
    gen.write((command + "\r\n").encode())
    time.sleep(0.3)
    text = gen.read(4096).decode(errors="replace").replace("\r", "")
    return [ln for ln in text.split("\n") if ln.startswith(("OK", "ERR"))]


def collect(scan: serial.Serial, seconds: float) -> list[list[int]]:
    """Return scanner reports as flat [min, avg, max, busy] * N lists."""
    scan.reset_input_buffer()
    buf = b""
    reports = []
    end = time.time() + seconds
    while time.time() < end:
        buf += scan.read(4096)
        while b"\n" in buf:
            raw, buf = buf.split(b"\n", 1)
            i = raw.find(b"CHSCAN,")
            if i < 0:
                continue
            try:
                v = [int(x) for x in raw[i:].decode().strip().split(",")[1:]]
            except ValueError:
                continue
            if len(v) >= 3 and len(v) == 3 + 4 * v[2]:
                reports.append(v[3:])
    # The first report may have started before the command took effect.
    return reports[1:]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--scanner", required=True, help="channel scanner VCOM port")
    ap.add_argument("--generator", required=True, help="tone generator VCOM port")
    ap.add_argument("--power", default="0", help="tone generator TX power in dBm (default 0)")
    ap.add_argument("--seconds", type=float, default=8.0, help="collection time per step")
    ap.add_argument("--busy-min", type=float, default=5.0,
                    help="minimum mean busy %% for an expected channel to pass")
    args = ap.parse_args()

    scan = serial.Serial(args.scanner, 115200, timeout=0.1)
    gen = serial.Serial(args.generator, 115200, timeout=0.1)
    print(*send(gen, f"power {args.power}"))

    failures = 0
    try:
        for label, command, expected in DEFAULT_STEPS:
            print(f"\n== {label}: {' '.join(send(gen, command))}")
            reports = collect(scan, args.seconds)
            if not reports:
                print("   no scanner reports received")
                failures += 1
                continue
            n = len(reports[0]) // 4
            mx = [statistics.mean(r[4 * k + 2] for r in reports) for k in range(n)]
            bz = [statistics.mean(r[4 * k + 3] for r in reports) for k in range(n)]
            print(f"   {len(reports)} reports")
            print("   RF:  " + " ".join(f"{k:4d}" for k in range(n)))
            print("   max: " + " ".join(f"{v:4.0f}" for v in mx))
            print("   busy:" + " ".join(f"{v:4.0f}" for v in bz))
            missing = [k for k in expected if bz[k] < args.busy_min]
            if missing:
                failures += 1
                print(f"   FAIL: expected busy channels below {args.busy_min}%: {missing}")
            elif expected:
                print(f"   PASS: RF {expected[0]}..{expected[-1]} busy as expected")
    finally:
        send(gen, "stop")

    print("\nRESULT:", "PASS" if failures == 0 else f"FAIL ({failures} step(s))")
    return 0 if failures == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
