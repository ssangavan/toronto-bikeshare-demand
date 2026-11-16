# Data sources

Raw files are not committed to GitHub because of their size. Download them
into data/raw/ as described below.

## Ridership
Bike Share Toronto Ridership Data, City of Toronto Open Data.
https://open.toronto.ca/dataset/bike-share-toronto-ridership-data
Years used: 2023, 2024, 2025 (downloaded November 2026).
Note: column names, date formats and user-type labels differ by year and
are standardized in notebooks/01_clean_and_combine.

## Weather
Environment Canada Historical Climate Data, daily.
Station: TORONTO INTL A (Station ID 51459, Climate ID 6158731).
Years used: 2023, 2024, 2025 (downloaded November 2026).
Limitation: the station is at Pearson airport, west of downtown.

## Holidays
Python `holidays` package (Ontario/Canada).