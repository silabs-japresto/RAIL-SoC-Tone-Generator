# RAIL Tone Generator

A bench signal source for testing the 2.4 GHz channel scanner
(`../bt_soc_channel_scan_freertos`). Send it a text command over the kit's
virtual COM port and it transmits on any of the 40 BLE RF channels:

- an unmodulated carrier (CW), seen as a single narrow spike;
- a PN9-modulated stream, roughly as wide as a BLE signal;
- a sweep across a range of channels;
- an imitation of a 20 MHz Wi-Fi channel or an 802.15.4 (Zigbee / Thread)
  channel.

It runs on the **xG24 Dev Kit (BRD2601B, EFR32MG24B310F1536IM48)** with
Simplicity SDK 2026.6.2. It's a bare-metal RAIL application based on the
*RAIL – SoC Empty* example.

> ⚠️ **Radio regulations:** this transmits continuously on purpose. Use it only
> on a lab bench or in a shielded enclosure, at low power (the default is
> 0 dBm), and stop it when you're done. Continuous carriers can interfere with
> nearby Wi-Fi and Bluetooth, and may not be allowed outside a test setting.

## How it works

- `sl_rail_util_init` (instance `inst0`) sets up RAIL with its built-in **BLE
  1 Mbps PHY** (`SL_RAIL_UTIL_INIT_PROTOCOL_INST0_DEFAULT`). That makes **RAIL
  channel k = 2402 + 2·k MHz**, the same channel plan as the scanner, so
  channel numbers mean the same thing on both kits. No Radio Configurator
  PHY is used.
- `sl_rail_start_tx_stream()` transmits until stopped, either
  `SL_RAIL_STREAM_CARRIER_WAVE` (CW) or `SL_RAIL_STREAM_PN9_STREAM`. To change
  channel, the stream is stopped and started again on the new channel.
- Sweeps are timed with the RAIL timer (`sl_rail_get_time()`) from the main
  loop.
- Calibrations that RAIL asks for (`SL_RAIL_EVENT_CAL_NEEDED`, e.g. the VCO
  after a temperature change) run between transmissions.
- **LED0** is on while it's transmitting.

| File | Purpose |
|---|---|
| `tone_generator.c/.h` | RAIL stream control, sweeps, TX power, calibration |
| `app_cli.c/.h` | Serial command parser (non-blocking, line based) |
| `app_init.c`, `app_process.c` | Hooks into `sl_main`: init, main loop, RAIL event callback |
| `tools/scan_validation.py` | Automated end-to-end test with the scanner kit |
| `rail_soc_tone_generator.slcp` | Components and configuration |

## Serial commands

Open the VCOM port at **115200 8N1**, with no flow control. Characters are
echoed back so it's usable in an interactive terminal. Every command answers
with **one line starting with `OK` or `ERR`**, so it's easy to script.

| Command | Action |
|---|---|
| `tone <ch>` (or `cw <ch>`) | Unmodulated carrier on one channel. |
| `pn9 <ch>` | PN9-modulated stream on one channel. |
| `sweep <first> <last> <dwell_ms> [cw\|pn9]` | Step through channels first..last, `dwell_ms` per channel. A range like `35 4` wraps (35…39, 0…4). |
| `wifi <1-13>` | Imitates Wi-Fi channel *n* (20 MHz centred on 2407 + 5·n MHz): a PN9 stream hops across every RF channel inside the band, 1 ms per channel. |
| `zigbee <11-26>` | Imitates 802.15.4 channel *n* (2405 + 5·(n − 11) MHz): PN9 on the nearest RF channel (always 1 MHz off, because RF channels are on even MHz). |
| `power <dBm>` | TX power, e.g. `power 0`, `power 10`, `power -5.5`. Applies immediately. The reply shows what the PA actually applied (it rounds to its nearest step and limits to its range; about +10 dBm on this kit). |
| `stop` | Stop transmitting. |
| `status` | Current mode, channel and power. |
| `help` | List the commands. |

A `<ch>` argument can be written three ways:

| Form | Example | Meaning |
|---|---|---|
| `k` | `17` | RF channel 0–39 (2402 + 2k MHz) |
| `b<n>` | `b15` | BLE channel index (0–36 data, 37/38/39 advertising) |
| `<MHz>` | `2436` | Frequency, even values 2402–2480 |

Example session:

```
> power 0
OK power 0.0 dBm
> tone 17
OK cw on RF 17 (BLE 15, 2436 MHz) at 0.0 dBm
> wifi 6
OK wifi 6 (2437 MHz): pn9 hop RF 13..22 (2428-2446 MHz), 1000 us per channel
> status
OK sweep pn9 RF 13..22 dwell 1000 us, now RF 16 (BLE 14, 2434 MHz), power 0.0 dBm
> stop
OK stopped
```

## Testing the channel scanner

1. Flash the scanner (`bt_soc_channel_scan_freertos`) on one kit and this
   project on the other. Put them about 10 cm–1 m apart.
2. Watch the scanner with its GUI (`tools/channel_scan_gui` in the scanner
   project), or run the automated check below.
3. Send commands to the tone generator and confirm that the scanner shows:

| Tone generator | What the scanner should show |
|---|---|
| `tone <k>` | One channel at ~100% busy with a high max; its neighbours stay near the noise floor. |
| `pn9 <k>` | The same, possibly a little energy on the adjacent channels. |
| `sweep 0 39 50` | The busy channel walks across the band (easiest to see in the waterfall). |
| `wifi 1/6/11` | A block of ~9 channels raised together, each ~10% busy (one 1 ms slot in nine). |
| `zigbee <n>` | A single busy channel at 2405 + 5·(n − 11) MHz ± 1 MHz. |
| `power -20` … `power 10` | The max on the active channel follows the power changes dB for dB. Use this to check the scanner's dynamic range. |

### Automated check

`tools/scan_validation.py` (needs `pyserial`) drives both kits, sending
commands and collecting scanner reports, and checks the expected channels:

```sh
python3 tools/scan_validation.py \
    --scanner   /dev/cu.usbmodem0004403265481 \
    --generator /dev/cu.usbmodem0004403477521
```

Results from the development setup (0 dBm, kits on the same desk, 8 s per
step):

| Step | Scanner result |
|---|---|
| CW tone on RF 30 | RF 30: 100% busy, max −42 dBm (neighbours ≤ −80 dBm) |
| PN9 on BLE 5 (RF 6) | RF 6: 100% busy, max −40 dBm |
| Wi-Fi 11 imitation | RF 26–34: max −44…−52 dBm, 7–11% busy each; RF 25 and RF 35 back at the noise floor |

Only one program can have a serial port open at a time. Close the GUI or any
terminals on those ports before running the script.

## Building and flashing

```sh
cd cmake_gcc
cmake --preset project
cmake --build --preset default_config
```

The application is linked at `0x08000000` and doesn't need a bootloader. To
flash it with the Simplicity Device Manager CLI:

```sh
SDM=~/.silabs/slt/installs/archive/sdm-darwin-arm64/sdm
$SDM adapter list --usb
$SDM adapter flash -a <serial> -f cmake_gcc/build/base/rail_soc_tone_generator.s37
```

### Regenerating

If you change the `.slcp`, regenerate with Simplicity Studio or `slc
generate`. Note that `slc` doesn't overwrite existing files in `config/`, so
**`.slcp` configuration overrides only reach config headers that didn't
exist yet**. The settings in `config/sl_rail_util_init_inst0_config.h` were
changed by hand to match the `.slcp`:
- `SL_RAIL_UTIL_INIT_PROTOCOLS_INST0_ENABLE`
- `SL_RAIL_UTIL_INIT_CALIBRATIONS_INST0_ENABLE`
- the two `..._CALIBRATION_*_NOTIFY_INST0_ENABLE` settings

Check them after any regeneration.

During generation the pin tool reports `Location mismatch for CTS/RTS`. VCOM
flow control is set to none and those signals are optional, so the messages
are harmless. Serial works as shown above.
