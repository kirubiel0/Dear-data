# Dear Data 100: Police Vehicle Diary

## Topic
For my Creative Coding / Programming with Java project, I recorded the number of police vehicles I saw each day and how many had sirens and/or blue lights switched on. I decided to record overall daily totals rather than separate geographical locations.

## Progress at 3 November 2026
- **25 daily records**, covering **10 October to 3 November 2026**.
- **222 vehicles seen** across those days.
- **92** with sirens and/or blue lights on (**41.4%**).
- The observations were originally logged in my phone's Notes app and have been transcribed into Excel and CSV for Processing.

## Files
- `Dear_Data_Police_Vehicles.xlsx`: editable table and summary chart of the observations.
- `police_vehicles_observations.csv`: the daily records, for easy use with Processing.
- `Dear_Data_25_Day_Evidence.png`: single screenshot-style image showing all 25 records for the submission.
- `PoliceVehicleDiary/PoliceVehicleDiary.pde`: a Processing sketch in Java mode. Each dot represents a vehicle. Blue dots mean sirens and/or blue lights were switched on.
- `PoliceVehicleDiary/data/police_vehicles_observations.csv`: copy of the data in Processing's required `data` directory.

## Running the Processing sketch
1. Open Processing and select **Java mode**.
2. Open `PoliceVehicleDiary/PoliceVehicleDiary.pde`.
3. Press **Run**. The sketch loads its CSV file from its `data/` folder.

## Data format
Each row is one day. `date` is an ISO date (YYYY-MM-DD), `vehicles_seen` is the total number of police vehicles observed that day, and `emergency_active` is the number displaying sirens and/or blue lights. The locations are not recorded separately.

## Notes about interpretation
These are personal sightings, not an official record of policing activity. Daily counts depend on where I travelled and how long I spent outside; they do not indicate the number of vehicles deployed or emergencies occurring in an area.
