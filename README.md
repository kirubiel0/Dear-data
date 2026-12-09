# Dear Data 100: A Diary of Police Vehicle Sightings

## Project Overview

This project was created for the Creative Coding component of my Programming with Java module at City, University of London.

For my Dear Data 100 project, I decided to record the number of police vehicles I observed each day and how many had their emergency sirens and/or blue lights activated.

My aim was to explore patterns in my daily observations and represent the information through a creative visualisation using Processing (Java).

## Data Collection

I collected data over **61 consecutive days, from 10 October to 9 December 2026**.

Each daily record contains:
- The date of observation.
- The total number of police vehicles observed.
- The number of vehicles with sirens and/or blue lights activated.

I initially recorded the observations using my phone's Notes app before transferring the data into Excel and CSV formats.

## Final Results

Across the 61-day observation period, I recorded:

- **61 days** of observations.
- **473 police vehicles** observed in total.
- **199 vehicles** with sirens and/or blue lights activated.
- **274 vehicles** without emergency signals.
- **42.1%** of observed police vehicles had emergency signals activated.

## Processing Visualisation

I developed a visualisation using Processing in Java mode to display my observations.

Each dot represents one police vehicle:

- **Blue dots:** Vehicles with sirens and/or blue lights activated.
- **Grey dots:** Vehicles without emergency signals activated.

The visualisation displays the daily observations chronologically across two rows, allowing differences between days to be compared.

It also displays the overall number of observations, total vehicles recorded and percentage using emergency signals.

## How to Run the Project

1. Download the `PoliceVehicleDiary` folder from this repository.
2. Open Processing and select Java mode.
3. Open `PoliceVehicleDiary.pde`.
4. Ensure the `data` folder containing `police_vehicles_observations.csv` is in the same sketch folder.
5. Click **Run** to display the visualisation.

The sketch automatically loads the CSV data and generates the visualisation. No mouse or keyboard interaction is required.

## Project Files

- `PoliceVehicleDiary.pde` — Processing code used to create the visualisation.
- `police_vehicles_observations.csv` — Dataset containing the daily observations.
- `README.md` — Project documentation.

## Reflection

This project helped me develop my understanding of collecting and organising data, using CSV files, and creating visualisations through Java programming.

It also allowed me to practise using methods, loops, variables and Processing's graphical functions to transform numerical observations into a visual representation.

The observations represent my personal experiences and should not be interpreted as official statistics on police activity.
