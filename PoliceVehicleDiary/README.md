# Dear Data 100 — A Diary of Police Vehicle Sightings

## What is this?
A Creative Coding sketch made in Processing (Java mode). It visualises daily police vehicle sightings logged in my phone's Notes app. One dot is one vehicle; blue dots indicate emergency sirens and/or blue lights were active and grey dots indicate they were not.

## Dataset
- **61 days**: 10 October to 9 December 2026 (inclusive)
- **473 police vehicles** observed in total
- **199 vehicles** with emergency signals active
- **42.1%** of the vehicles observed displayed emergency signals
- These are personal sightings, not official police statistics.

## Run it
1. Open Processing in **Java mode**.
2. Select **File → Open**, then open `PoliceVehicleDiary.pde` in this folder.
3. Click **Run ▶**. The sketch reads `data/police_vehicles_observations.csv` automatically.
4. No clicks or keyboard interaction are needed. The entire 61-day visual diary is displayed.

## Files
- `PoliceVehicleDiary.pde`: Processing (Java mode) sketch.
- `data/police_vehicles_observations.csv`: daily data table (date, vehicles_seen, emergency_active).

## GitHub
Upload this entire `PoliceVehicleDiary` folder to your existing `Dear-data` GitHub repository and commit/push the update. Do not change or backdate commit timestamps.
