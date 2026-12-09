# Reference component CAD

These files are used for mechanical clearance and mounting verification. They are not printable mount parts. Run `download_reference_models.ps1` to fetch them from their official sources.

- `raspberry-pi-5-official-step.zip`: official Raspberry Pi 5 STEP model.
- `waveshare-ups-module-3s-step.zip`: official Waveshare UPS Module 3S STEP model, including the three-cell holder.
- `realsense-d400-depth-cameras-cad.zip`: official RealSense D400 camera package; use `D415_Solid.SLDPRT` for this robot.

The script also expands the archives into same-named folders for convenient CAD import. Downloaded vendor files are intentionally ignored by Git.

An exact SLAMTEC model is intentionally not included yet because the different RPLIDAR versions have different bodies, connector locations, and mounting patterns. Download the matching official model from https://www.slamtec.com/en/support after confirming the label on the sensor.
