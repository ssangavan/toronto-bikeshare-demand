# Toronto Bike Share: What Drives Daily Ridership, and Can We Forecast It?

## Question
How do season, weather, day of week and rider type affect daily Bike Share Toronto demand, and how accurately can a model forecast it to help with bike rebalancing and staffing?

## Summary
- Analyzed **20.4 million trips (2023-2025)** joined to daily weather, using SQL, Python and Power BI.
- Summer dominates: July, August and September were the busiest months every year. Days below -5 °C averaged 5,510 rides vs. 29,337 at 20-25 °C.
- On summer days, rain (1 mm or more) was associated with about **18% fewer rides** (25,191 vs. 30,804).
- A gradient boosting model forecasts daily rides with **43% less error than a same-weekday-last-week baseline** (MAE 2,219 vs. 3,919 rides) on a held-out year.

![Daily rides](docs/images/01_daily_rides.png)

## Data
| Source | Details |
| --- | --- |
| Ridership | Bike Share Toronto trip data, City of Toronto Open Data (2023-2025) |
| Weather | Environment Canada daily data, Toronto Pearson airport station |
| Holidays | Python `holidays` package (Ontario) |

Raw files are not included because of their size. See [data/README.md](data/README.md) for download instructions.

## Approach
1. **Clean and combine** (`notebooks/01_clean_and_combine.ipynb`): standardized three years of files with different column names, date formats and labels. Removed 52,364 trips (0.26%): trips under 60 seconds (49,726) and over 24 hours (2,638). Every rule is logged in [docs/cleaning_log.csv](docs/cleaning_log.csv).
2. **SQL analysis** (`sql/`, run from `notebooks/02_sql_analysis.ipynb`): 11 queries using joins, CTEs and window functions (`LAG`, `RANK`, rolling averages) on a SQLite database.
3. **Exploration** (`notebooks/04_exploratory_charts.ipynb`): five charts of seasonality, weather and rider mix.
4. **Forecasting** (`notebooks/05_forecasting.ipynb`): next-day ridership model with a time-based split (train 2023-2024, test 2025).
5. **Dashboard** (`dashboard/toronto_bikeshare.pbix`): three-page Power BI report.

## Key findings
The full list is in [docs/findings.md](docs/findings.md). "Associated with" is used deliberately, because ridership also grew about 37% over these years (15,615 to 21,350 rides per day).

- **Seasonality:** the busiest month had 340% (2023), 343% (2024) and 851% (2025) more trips than the quietest.
- **Commute pattern:** weekday trips peak at 8 am and again at 5 pm, which is the busiest hour of the week (about 2,208 trips on average). Weekends show one broad peak from 11 am to 7 pm.
- **Rider mix (2024-2025):** casual riders were 25-36% of trips in summer and 7-11% in winter.
- **Stations:** demand is spread widely. The busiest station, York St / Queens Quay W, has about 0.7% of all trips.

| Temperature vs. rides | Rain, June-August |
| --- | --- |
| ![](docs/images/02_rides_vs_temperature.png) | ![](docs/images/03_summer_rain_effect.png) |

| Hourly pattern | Casual share |
| --- | --- |
| ![](docs/images/04_hourly_profile.png) | ![](docs/images/05_casual_share.png) |

## Forecast results (test year: 2025)
| Model | MAE (rides/day) | RMSE | WAPE | Bias |
| --- | --- | --- | --- | --- |
| Naive: same weekday last week | 3,919 | 5,343 | 18.4% | +47 |
| Gradient boosting, predicts rides | 3,258 | 4,309 | 15.3% | -2,158 |
| **Gradient boosting, predicts ratio to last 7 days** | **2,219** | **3,120** | **10.4%** | +227 |

Average ridership in the test year was 21,350 rides per day. 56% of days were within 10% of actual and 74% within 20%. Error is lowest in July to September (WAPE 5.8% to 6.9%) and highest in winter and early spring, when volumes are small.

![Forecast vs. actual](docs/images/08_forecast_ratio_model.png)

**Why the ratio target:** predicting rides directly under-predicted the 2025 summer peak by about 2,160 rides per day, because tree models can't predict above what they saw in training and 2025 summers exceeded 2023-2024. Predicting each day's rides as a ratio to the previous 7 days' average fixed most of this. This idea came after seeing the first 2025 results, so I checked it on a separate split (train 2023, test 2024), where it also won (MAE 2,034 vs. 3,039 for the plain model and 3,554 for the baseline). That validation used only one training year, so treat it as a sanity check.

## Dashboard
![Overview](docs/images/dash_1_overview.png)
![Patterns](docs/images/dash_2_patterns.png)
![Forecast](docs/images/dash_3_forecast.png)

## Limitations
- **Actual weather, not forecasts.** The model uses each day's observed weather. A real deployment would only have a forecast, so real accuracy would be somewhat lower.
- **One test year.** All headline numbers come from a single held-out year (2025).
- **Weather station.** Toronto Pearson is west of downtown, so it is a proxy for downtown conditions.
- **Unexplained misses.** The ten largest errors (8,000 to 12,400 rides) were mostly on dry days, and the model has no information about events, closures or the timing of rain within a day.
- **Holidays and snow.** Their effects couldn't be estimated reliably because the test year has few such days.
- **2023 rider types.** The member label stops appearing mid-year in the 2023 file, so member vs. casual analysis covers 2024-2025 only.
- **2025 station names.** In the 2025 source file, the end-station name column duplicates the start-station name for about 91% of trips, while end-station IDs look consistent. Station names were rebuilt from start-station IDs and names, and routes use IDs only.
- **Short trips.** The City says it publishes only trips over 60 seconds, but the files contain 49,726 shorter ones, which were removed.

## How to run
1. Download the data as described in [data/README.md](data/README.md) into `data/raw/` (ridership files) and `data/raw/weather/`.
2. Create an environment and install the packages: `pip install -r requirements.txt` Developed with Python 3.12
3. Run the notebooks in this order: `01_clean_and_combine`, `03_station_check`, `02_sql_analysis`, `04_exploratory_charts`, `05_forecasting`. Notebook 01 builds the SQLite database, 03 replaces its station lookup, and 02 and 04 read from it. Notebook 02 also exports the files the dashboard uses.
4. Open `dashboard/toronto_bikeshare.pbix` in Power BI Desktop (it needs the CSVs in `dashboard/data/` and `dashboard/`).

## Tools
Python (pandas, scikit-learn, matplotlib, seaborn), SQL (SQLite), Power BI, Git.