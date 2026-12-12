# Roomba 552 Raspberry Pi sensor stack

![Corrected assembly preview](stl/assembly_corrected.png)

![Rear, rear-right, right and left views of the assembly](stl/assembly_views.png)

Rear, rear-right, right and left views. The printed parts come from the STLs; the
Pi 5, UPS, D415 and RPLIDAR C1 are size-accurate stand-in blocks.

Parametric, printable two-level robotics stack for a Roomba 552, Raspberry Pi 5,
Waveshare UPS Module 3S, Intel RealSense D415, and an RPLIDAR.

This design replaces the removed Roomba 500/600-series top cover and adds a rigid two-level robotics stack:

- lower deck: Raspberry Pi 5, Waveshare UPS Module 3S and front-facing RealSense D415;
- upper deck: centered RPLIDAR C1 with an unobstructed 360-degree scan plane;
- base: four printable quadrants using the original cover's four snap clips, with no holes drilled into the Roomba.

The source file is [`cad/roomba_552_sensor_stack.scad`](cad/roomba_552_sensor_stack.scad). Set the `part` variable at the top before rendering and exporting each STL.

## Print these parts

1. `clip_test` first
2. The base: `base_full` on a printer with a bed of 295 mm or more (Bambu Lab H2D),
   or `base_q1`, `base_q2`, `base_q3` and `base_q4` on a smaller one (Bambu Lab A1 mini)
3. `lower_deck`
4. `lidar_deck`
5. `d415_bracket`
6. `standoffs`, all 16 spacers on one plate

| Part | Size (mm) | H2D | A1 mini |
|---|---|---|---|
| `clip_test` | 31 x 38 x 13 | yes | yes |
| `base_full` | 294 x 286 x 13 | yes | no, print the quadrants |
| `base_q1` to `base_q4` | 147 x 144 x 13 each | yes | yes, one per plate |
| `lower_deck` | 180 x 120 x 4 | yes | yes |
| `lidar_deck` | 130 diameter x 4 | yes | yes |
| `d415_bracket` | 116 x 24 x 38 | yes | yes |
| `standoffs` | 58 x 56 x 66 | yes | yes |

Every part except `base_full` fits a 180 x 180 mm bed.

Both decks have lightening cutouts (a honeycomb in the lower deck, spokes in the
LiDAR deck), which save about 30% of their plastic and print time. Every hole
keeps a solid ring and the edges keep a solid frame. For solid decks, set
`lighten_decks = false` in the SCAD file and re-export them.

Recommended material: PETG or ASA (ASA only on an enclosed printer). Use four perimeters and 30% gyroid infill. Print the cover quadrants and both decks flat. Print the D415 bracket on its base flange. Do not use PLA: besides softening in a hot car or direct sun, PLA snap clips are brittle and can break while the cover is pushed on. Test `clip_test` on the Roomba before printing the base.

## Bambu Lab A1 mini printing guide

The A1 mini has a 180 x 180 x 180 mm build volume, so print the base as the four
quadrants instead of `base_full`. The quadrants are joined into one rigid cover
by the lower deck during assembly.

The A1 mini is an open-frame printer, so use PETG, not ASA or ABS, which warp
without an enclosure.

Recommended Bambu Studio settings:

- Printer: Bambu Lab A1 mini, 0.4 mm nozzle
- Plate: textured PEI, cleaned with dish soap and water
- Filament: PETG or PETG-HF
- Layer height: 0.20 mm
- Wall loops: 4
- Top and bottom shell layers: 5
- Sparse infill: 30% gyroid
- Brim: 5 mm on each base quadrant; none on the lower deck (it is the full 180 mm bed width, so there is no room for one); 3 mm on the D415 bracket if needed
- Supports: off for the decks; paint support only beneath the small snap-hook overhangs if the clip preview shows poor bridging
- Keep the printer out of drafts; on an open frame they are the main cause of PETG lifting at the corners

For a faster print without losing strength: use Bambu PETG HF with its own
A1 mini profile, 0.24 mm layers for the decks (keep 0.20 mm for the base
quadrants, whose snap clips need the detail), and 3 walls with 15% infill on the
decks. Keep 4 walls on the D415 bracket, which carries the camera.

Plates:

- Plate 1: `clip_test.stl`. Rotate it so the broad smooth face lies on the build plate
   and the retaining clip points upward. Test it on the Roomba before printing
   the rest, as described in the H2D guide below.
- Plates 2 to 5: `base_q1.stl` to `base_q4.stl`, one per plate. Use **Lay on Face** on
   the broad smooth face so the clips point upward. Center each piece on the
   plate; at 147 x 144 mm it leaves about 15 mm each side.
- Plate 6: `lower_deck.stl` alone, with its 180 mm side along the bed's X or Y axis
   (turning it diagonally makes it wider, not narrower). Clean the plate well and
   print the first layer slowly, since there is no brim.
- Plate 7: `lidar_deck.stl`.
- Plate 8: `d415_bracket.stl`, standing on its base flange.

Write the quadrant's name on its underside before removing it from the plate,
so the four are easy to match up: `base_q1` front-right, `base_q2` front-left,
`base_q3` rear-left, `base_q4` rear-right (front is the camera side).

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

The standoffs are printed spacer tubes (`standoffs.stl`). A screw passes
through each one into a nut on the far side, so the plastic is only squeezed and
no printed thread carries load. Metal female-female standoffs of the same
lengths also work, with shorter screws.

| Joint | Printed spacers | Screws and nuts |
|---|---|---|
| Cover to lower deck | 4 x 16 mm, M4 | 4 x M4 x 30 button-head, washer and nyloc on top of the deck. The head sits in the recess in the pad under the cover, clear of the Roomba |
| Lower deck to LiDAR deck | 4 x 66 mm, M4 | 4 x M4 x 80 with a plain nut and threadlocker, or M4 threaded rod with a nut at each end |
| Raspberry Pi 5 | 4 x 6 mm, M2.5 | 4 x M2.5 x 16, nut under the deck |
| Waveshare UPS | 4 x 6 mm, M3 | 4 x M3 x 16, nut under the deck. Plastic spacers are nonconductive, which the UPS needs |

To use M4 heat-set inserts in the tall spacers instead of a long screw, enlarge
the hole at each end to the insert's size before exporting.

Print the standoffs plate upright, as exported, so the screws squeeze the
layers together: 6 walls (which makes the tubes solid), 0.20 mm layers, 5 mm
brim for the 66 mm spacers. Printing all 16 together gives each layer time to
cool. If the tall ones wobble near the top, raise the filament's minimum layer
time.

- 2 x M4 screws and nuts: D415 bracket to lower deck
- 2 x M3x6 screws: D415 to bracket; do not exceed 3 mm insertion into the camera
- 4 x M2.5 x 8 screws: RPLIDAR C1 to the LiDAR deck (through 4 mm of deck, at most 4 mm into the LiDAR, per the SLAMTEC datasheet)

Use washers under all screw heads that touch printed plastic. Use nyloc nuts or medium-strength removable threadlocker on the robot-frame fasteners.

## Placement and mechanical interface

- The four dark-grey base quadrants replace the Roomba 552 decorative faceplate. Their molded underside snap clips engage the original 500-series chassis locations. No holes are drilled in the Roomba.
- The orange lower deck bolts across all four base quadrants and locks them into one rigid assembly.
- The Raspberry Pi 5 mounts on the right side of the lower deck, next to the Roomba's mini-DIN port.
- The Waveshare UPS Module 3S and its three 18650 cells mount on the left side of the lower deck.
- The RealSense D415 mounts horizontally in the black bracket at the front, with its lenses facing forward.
- The RPLIDAR sits on the blue circular upper deck so its 360-degree scan is unobstructed.
- The Roomba 7-pin mini-DIN port is on the right, just behind the centre (seen from above, front forward). It remains open through the replacement faceplate. A side-open notch in the lower deck lets the cable reach the Pi, and two nearby slots provide cable-tie strain relief.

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

## Snap clips

The cover's four snap clips are rebuilt from the original 1.2 mm strips: the rim is
cut back around each clip so the whole clip can flex, the clip tapers from 1.6 mm at
the root to 1.0 mm at the tip, and both root corners are filleted. The outer face and
barb are unchanged, so they latch the same way, but they strain about 30% less going
on. Set `strong_clips = false` in the SCAD file to restore the original clips.

## Assembly order

1. Print one base quadrant first and check that its factory-style clip engages and releases cleanly. Do not force a tight clip. Then test-fit all four quadrants with the Roomba powered off.
2. Place the four 16 mm spacers on the quadrant mounting holes, then attach the lower deck. This ties the four quadrants into one rigid cover.
3. Mount the Pi and UPS on their standoffs. Keep the UPS acrylic insulating plate installed because its underside contains exposed conductors.
4. Bolt the D415 bracket to the two front holes and attach the camera with M3x6 screws.
5. Install the four tall standoffs and the LiDAR deck.
6. Mount the RPLIDAR C1 on its four M2.5 holes (43 mm square). Route USB and power cables through the central openings and secure them for strain relief.
7. Add a removable safety tether from the tower to a structural chassis point. Do not tether to the movable bumper, carry handle, CLEAN button, or wiring.

The RPLIDAR must remain on the uppermost level. A plate, camera, cable or standoff crossing its scan plane will create a blind sector.

## Verified component dimensions

- Waveshare UPS Module 3S: 60 x 93 x approximately 23.1 mm; M3 holes on a 46 x 86 mm rectangle.
- Raspberry Pi 5: 85 x 56 mm; mounting holes on a 58 x 49 mm rectangle.
- RealSense D415: 99 x 23 x 20 mm; two rear M3 mounting holes 45 mm apart.

The base mesh under `reference/base-faceplate` is derived from the Creative Commons Attribution-ShareAlike iRobot cover model. Preserve its attribution and share-alike license when redistributing derivatives.

