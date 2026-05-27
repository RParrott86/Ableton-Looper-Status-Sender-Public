# Ableton Looper Status Sender

A Max for Live MIDI Effect that monitors up to 4 Looper instances in Ableton Live and sends configurable MIDI CC messages based on each looper's state (Stopped, Recording, Playing, Overdubbing).

## Installation

1. Copy `LooperStatusSender.amxd` and `looper_cc_config.js` to your Ableton User Library:
   - `User Library/Presets/MIDI Effects/Max MIDI Effect/`
2. Drag `LooperStatusSender.amxd` onto a MIDI track in Ableton Live.

**Important:** `looper_cc_config.js` must be in the same folder as the `.amxd` file.

## Usage

The device automatically detects Looper instances on the selected track and broadcasts their states as MIDI CC messages.

### CC Map Configuration

Click the **CC Map** button on the device to open the configuration matrix. The matrix lets you set the **MIDI Channel**, **CC Number**, and **CC Value** for each state of each looper:

| Looper | State | Default Channel | Default CC# | Default Value |
|--------|-------|----------------|-------------|---------------|
| 1 | Stopped | 16 | 9 | 6 |
| 1 | Recording | 16 | 9 | 4 |
| 1 | Playing | 16 | 9 | 10 |
| 1 | Overdubbing | 16 | 9 | 8 |
| 2 | Stopped | 16 | 10 | 6 |
| 2 | Recording | 16 | 10 | 4 |
| 2 | Playing | 16 | 10 | 10 |
| 2 | Overdubbing | 16 | 10 | 8 |
| 3 | Stopped | 16 | 11 | 6 |
| 3 | Recording | 16 | 11 | 4 |
| 3 | Playing | 16 | 11 | 10 |
| 3 | Overdubbing | 16 | 11 | 8 |
| 4 | Stopped | 16 | 12 | 6 |
| 4 | Recording | 16 | 12 | 4 |
| 4 | Playing | 16 | 12 | 10 |
| 4 | Overdubbing | 16 | 12 | 8 |

Click **defaults** in the matrix window to reset all values to the defaults shown above.

## Files

- `LooperStatusSender.amxd` — The compiled Max for Live device
- `looper_cc_config.js` — JavaScript engine for configurable CC output
- `LooperCCMatrix.maxpat` — Subpatcher source for the CC configuration matrix UI
- `build_amxd.ps1` — PowerShell build script that assembles the `.amxd` from the original device and new components

## Building from Source

To rebuild the `.amxd` file after modifying `LooperCCMatrix.maxpat` or `looper_cc_config.js`:

```powershell
powershell -ExecutionPolicy Bypass -File build_amxd.ps1
```

This requires the original `LooperMonitor1.amxd` at the path specified in the script.
