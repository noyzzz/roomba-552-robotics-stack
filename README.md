# Roomba 552 Raspberry Pi sensor stack

![Corrected assembly preview](stl/assembly_corrected.png)

Parametric, printable two-level robotics stack for a Roomba 552, Raspberry Pi 5,
Waveshare UPS Module 3S, Intel RealSense D415, and an RPLIDAR.

This design replaces the removed Roomba 500/600-series top cover and adds a rigid two-level robotics stack:

- lower deck: Raspberry Pi 5, Waveshare UPS Module 3S and front-facing RealSense D415;
- upper deck: centered RPLIDAR with an unobstructed 360-degree scan plane;
- base: four printable quadrants using the original cover's four snap clips, with no holes drilled into the Roomba.

The source file is [`cad/roomba_552_sensor_stack.scad`](cad/roomba_552_sensor_stack.scad). Set the `part` variable at the top before rendering and exporting each STL.

## Print these parts

1. `clip_test` first
2. `base_full` on a Bambu Lab H2D or other 320+ mm printer
3. `lower_deck`
4. `lidar_deck`
5. `d415_bracket`

For printers smaller than 295 mm, print `base_q1`, `base_q2`, `base_q3`, and
`base_q4` instead of `base_full`.

The four base pieces are each smaller than 170 x 170 mm. The largest other part is 195 x 120 mm, so everything fits a typical 220 x 220 mm printer.

Recommended material: PETG or ASA. Use four perimeters and 30% gyroid infill. Print the cover quadrants and both decks flat. Print the D415 bracket on its base flange. Do not use PLA for a robot that may sit in a hot car or direct sun.

## Bambu Lab H2D printing guide

The H2D supports a 325 x 320 x 325 mm single-nozzle build volume, so the 294.5
mm one-piece `base_full.stl` fits. Use single-nozzle mode; dual-nozzle mode has a
smaller per-part printable width.

Recommended Bambu Studio settings:

- Printer: Bambu Lab H2D, 0.4 mm nozzle, single-nozzle mode
- Plate: textured PEI, cleaned with dish soap and water
- Filament: PETG or PETG-HF
- Layer height: 0.20 mm
- Wall loops: 4
- Top and bottom shell layers: 5
- Sparse infill: 30% gyroid
- Brim: 5 mm on `base_full`; 3 mm on the D415 bracket if needed
- Supports: off for the decks; paint support only beneath the small snap-hook overhangs if the clip preview shows poor bridging

Import `clip_test.stl` first. Rotate it so the broad smooth face lies on the
build plate and the retaining clip points upward. After it cools completely,
test it gently on one Roomba attachment location. The clip should engage and
release without whitening, cracking, or requiring excessive force.

For `base_full.stl`, use **Lay on Face** on the broad smooth face. The four clips
must point upward during printing but downward when the finished plate is
installed on the Roomba. Print the full base alone on its plate. Print the lower
deck, LiDAR deck, and D415 bracket on a second plate.

## Fasteners

- 4 x M4 screws plus 12 mm standoffs: cover quadrants to lower deck
- 4 x M4 screws plus 65–70 mm standoffs: lower deck to LiDAR deck
- 4 x M2.5 screws plus 6 mm standoffs: Raspberry Pi 5
- 4 x M3 screws plus 6 mm nonconductive standoffs: Waveshare UPS
- 2 x M4 screws and nuts: D415 bracket to lower deck
- 2 x M3x6 screws: D415 to bracket; do not exceed 3 mm insertion into the camera
- RPLIDAR fasteners: select after confirming the exact RPLIDAR model

Use washers under all screw heads that touch printed plastic. Use nyloc nuts or medium-strength removable threadlocker on the robot-frame fasteners.

## Placement and mechanical interface

- The four dark-grey base quadrants replace the Roomba 552 decorative faceplate. Their molded underside snap clips engage the original 500-series chassis locations. No holes are drilled in the Roomba.
- The orange lower deck bolts across all four base quadrants and locks them into one rigid assembly.
- The Raspberry Pi 5 mounts on the left side of the lower deck.
- The Waveshare UPS Module 3S and its three 18650 cells mount on the right side of the lower deck.
- The RealSense D415 mounts horizontally in the black bracket at the front, with its lenses facing forward.
- The RPLIDAR sits on the blue circular upper deck so its 360-degree scan is unobstructed.
- The Roomba 7-pin mini-DIN area remains open through the replacement faceplate. A side-open notch in the lower deck lets the cable reach the Pi, and two nearby slots provide cable-tie strain relief.

The official Pi 5 and UPS source STEP files and RealSense D415 source CAD can be downloaded under `reference/components`. They are reference models, not printable parts. The OpenSCAD preview uses lightweight component envelopes so it remains responsive.

Vendor CAD is not committed to GitHub. On Windows, run
`reference/components/download_reference_models.ps1` to download and extract the
official Pi 5, UPS Module 3S, and D415 CAD packages into the expected folders.

Reference CAD sources:

- Raspberry Pi 5 official product-information portal: https://pip.raspberrypi.com/categories/892-raspberry-pi-5
- Waveshare UPS Module 3S official model: https://www.waveshare.com/wiki/UPS_Module_3S
- RealSense D400 camera CAD package: https://dev.realsenseai.com/docs/cad-files/
- SLAMTEC support/model downloads: https://www.slamtec.com/en/support

The RPLIDAR body is currently a generic 100 mm clearance envelope. Replace it with the official model after confirming whether the sensor is A1, A2, A3, C1, S2, or another version.

There is no verified public full-body Roomba 552 CAD model in this project. The interface comes from the exact 500/600-series replacement-faceplate geometry, so test one printed clip before committing to the whole assembly.

## Assembly order

1. Print one base quadrant first and check that its factory-style clip engages and releases cleanly. Do not force a tight clip. Then test-fit all four quadrants with the Roomba powered off.
2. Place the four 12 mm standoffs through the quadrant mounting holes, then attach the lower deck. This ties the four quadrants into one rigid cover.
3. Mount the Pi and UPS on their standoffs. Keep the UPS acrylic insulating plate installed because its underside contains exposed conductors.
4. Bolt the D415 bracket to the two front holes and attach the camera with M3x6 screws.
5. Install the four tall standoffs and the universal LiDAR deck.
6. Mount the RPLIDAR only after confirming its hole pattern. Route USB and power cables through the central openings and secure them for strain relief.
7. Add a removable safety tether from the tower to a structural chassis point. Do not tether to the movable bumper, carry handle, CLEAN button, or wiring.

The RPLIDAR must remain on the uppermost level. A plate, camera, cable or standoff crossing its scan plane will create a blind sector.

## Verified component dimensions

- Waveshare UPS Module 3S: 60 x 93 x approximately 23.1 mm; M3 holes on a 46 x 86 mm rectangle.
- Raspberry Pi 5: 85 x 56 mm; mounting holes on a 58 x 49 mm rectangle.
- RealSense D415: 99 x 23 x 20 mm; two rear M3 mounting holes 45 mm apart.

The base mesh under `reference/base-faceplate` is derived from the Creative Commons Attribution-ShareAlike iRobot cover model. Preserve its attribution and share-alike license when redistributing derivatives.

