# OMEGA72 VGA Camera Pairs

This repository contains one MicroLab Arduino sketch: `OMEGA72_VGA_CameraPairs.ino`.
It captures a photo with two external red LEDs, then a photo with the camera's
built-in flash. The Hydrogel experiment firmware lives in a separate repository.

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

Open `OMEGA72_VGA_CameraPairs.ino` from this folder in Arduino IDE. The ZIP
supplied for this project also contains a private `identity.h` used by the
online upload workflow. That file is kept on the local Mac and ignored by Git;
it is deliberately absent from this public source repository. If the upload
workflow requires it, keep a local copy next to the sketch.

## Repository layout

```text
OMEGA72_VGA_CameraPairs/
├── OMEGA72_VGA_CameraPairs.ino
├── libraries/MicroLab/       required MicroLab library source
├── scripts/                  terminal compile, upload, and port helpers
├── .gitignore
└── README.md
```
