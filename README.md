# OMEGA72 VGA Camera Pairs

This repository contains one MicroLab Arduino sketch: `OMEGA72_VGA_CameraPairs.ino`.
It captures a photo with two external red LEDs, then a photo with the camera's
built-in flash. The Hydrogel experiment firmware lives in a separate repository.

For the original two-tab Arduino folder layout, download the
[OMEGA72_VGA_CameraPairs.zip](https://github.com/Pavel-Pomozov/OMEGA72_VGA_CameraPairs/releases/latest/download/OMEGA72_VGA_CameraPairs.zip)
release asset. GitHub's **Code → Download ZIP** includes the whole source repo
instead. Both downloads include only the safe placeholder identity file, never
private upload credentials.

## Hardware and timing

- GPIO 5 and 6 control the external red LEDs. Use suitable resistors or LED
  drivers.
- GPIO 7 is configured LOW for the vibration-motor driver and is never activated
  by this sketch. Never connect a motor directly to a GPIO.
- Camera resolution `8` is VGA (640 × 480). The supplied MicroLab camera API
  requires at least 25 seconds between individual VGA photos, so each pair takes
  roughly 50 seconds or longer.
- Confirm the pin map, camera acknowledgements, lighting, and actual timing on
  the MicroLab simulator before relying on the sequence.

## Terminal setup

This repository includes the MicroLab library needed to compile the sketch.
On this Mac, Arduino IDE provides the CLI and the ISS300 board core:

```bash
cd ~/OMEGA72_VGA_CameraPairs
./scripts/doctor.sh
./scripts/compile.sh
./scripts/list-ports.sh
```

After connecting a MicroLab board with a data-capable USB cable, run:

```bash
./scripts/upload.sh
```

With exactly one MicroLab serial port connected, the upload script can detect
it automatically. If it cannot identify one, run `./scripts/list-ports.sh`
and pass the actual MicroLab port shown there to `./scripts/upload.sh`. The
script compiles first and uploads only if compilation succeeds.

## Arduino IDE and credentials

Open `OMEGA72_VGA_CameraPairs/OMEGA72_VGA_CameraPairs.ino` in Arduino IDE. The
matching sketch folder contains an `identity.h` tab with placeholders, so a
GitHub ZIP download has the same two-file sketch layout as the supplied ZIP.
The placeholder contains no real credentials. Before using an upload workflow
that requires identity values, replace `YOUR_HARDWARE_ID_HERE` and
`YOUR_UPLOAD_PASSWORD_HERE` with the values issued for your MicroLab/QUEST
setup. Do not commit a file after putting real credentials in it.

On the project owner's Mac, private values are preserved in the ignored local
file `OMEGA72_VGA_CameraPairs/identity.local.h`. A downloaded copy does not
include that private file; each user must enter their own assigned values.

## Repository layout

```text
OMEGA72_VGA_CameraPairs/
├── OMEGA72_VGA_CameraPairs/
│   ├── OMEGA72_VGA_CameraPairs.ino
│   └── identity.h             safe placeholder for the Arduino IDE tab
├── libraries/MicroLab/       required MicroLab library source
├── scripts/                  terminal compile, upload, and port helpers
├── .gitignore
└── README.md
```
