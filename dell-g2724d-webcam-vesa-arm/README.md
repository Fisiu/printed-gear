# Dell G2724D VESA 75 Left-Edge Webcam Mount (Anker PowerConf C200)

A 100% 3D-printable, zero-metal-hardware VESA 75×75 mounting arm designed to position an **Anker PowerConf C200** cleanly past the left edge of a **Dell G2724D** 27" monitor while leaving the VESA 100×100 monitor arm mount untouched.

## Features

* **No Metal Fasteners Needed:** Includes printable VESA 75 expansion rivet pins, M6 knurled thumbscrews/nuts, and a flat-printed 1/4"-20 camera screw.
* **Recessed Pocket & Dome Clearance:** Features a 21 mm step-out riser (clearing the G2724D's ~17 mm deep VESA pocket and rear housing ridge) and a circular relief cutout for the VESA plate's central stamped dome.
* **Full 3-Axis Framing Control:**
  * **Yaw (Left/Right):** ±45° curved radial track with 15° alignment ticks.
  * **Lateral Reach:** ±8 mm in/out slide slot (250 mm clear span past the riser).
  * **Pitch & Height:** Vertical L-head holds the C200's hinged leg at 90° for full native up/down tilt, plus a 14 mm vertical height slot.
* **250×250 mm Bed Friendly:** Split into two interlocking halves joined by a 36 mm bolted lap joint (sized for Anycubic Kobra S1 / standard 250 mm beds).

## Print Settings

* **Material:** PETG or ASA recommended (avoids long-term PLA creep under cantilever load).
* **Layer Height:** `0.16 mm` or `0.20 mm` (needed for clean M6 and 1/4"-20 threads).
* **Walls / Perimeters:** `4–5` walls with `25%` gyroid infill.
* **Supports:** Minimal tree/organic supports only under the VESA step-out overhang on Plate 1; zero supports needed for Plate 2 or any fasteners.

## Files

* `webcam-vesa75-arm.scad` — Parametric OpenSCAD source (`plate = 1` for arm halves, `plate = 2` for vertical head and fasteners).
* `plate1-arm-halves.stl` — Rear VESA 75 arm half + front swivel deck half.
* `plate2-head-and-fasteners.stl` — Vertical camera L-head, 4× M6 thumbscrews/nuts, 1× 1/4"-20 camera screw, washers, and 2× VESA 75 expansion pins.
