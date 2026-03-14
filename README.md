# Titanic: From Data to Insight

A complete data pipeline that takes raw Titanic passenger data, normalizes it into a relational MySQL database, runs analytical SQL queries, and visualizes the findings in a Jupyter Notebook report.

## Research Questions

1. **How did socioeconomic status (ticket class) and gender affect survival?**
2. **Did traveling with family improve a passenger's chances of survival?**

## Key Findings

- 1st Class passengers had a **63% survival rate** — nearly triple that of 3rd Class (24.2%)
- **96.8%** of 1st Class women survived vs. only **13.5%** of 3rd Class men
- Small families (2–3 members) had the highest survival rates, peaking at **72.4%**
- Solo travelers survived at only **30.4%**; very large families (7+) had **0% survival**

## Database Schema

The raw dataset is normalized into 3 tables following Option A (split one dataset):

```
ticket_class (class_id PK, class_name)
       │
       └──< passengers (passenger_id PK, name, sex, age, sib_sp, parch,
port (port_id PK, port_name)          ticket, fare, cabin, survived,
       │                               class_id FK, port_id FK)
       └──<
```

## Project Structure

```
sql_mini_project/
├── README.md
├── data-processing.ipynb          # ETL: load, clean, normalize, export CSVs
├── main.ipynb                     # Report: load query results, visualize findings
├── sql-scripts/
│   ├── create-schema.sql          # MySQL DDL (CREATE DATABASE, CREATE TABLE)
│   └── queries.sql                # 8 analytical SQL queries
├── data/
│   ├── raw/
│   │   └── titanic_dataset.csv    # Original Kaggle Titanic training set (891 rows)
│   ├── processed/
│   │   ├── ticket_class.csv       # Lookup table: 3 ticket classes
│   │   ├── port.csv               # Lookup table: 3 embarkation ports
│   │   └── passengers.csv         # Main table with foreign keys (891 rows)
│   └── query-results/
│       ├── 1. Survival rate by ticket class.csv
│       ├── 2. Survival rate by embarkation port.csv
│       ├── 3. Survival rate by sex and ticket class.csv
│       ├── 4. Age group survival analysis.csv
│       ├── 5. Family size vs. survival.csv
│       ├── 6. Average fare by class and port.csv
│       ├── 7. Top 10 highest-fare passengers.csv
│       └── 8. Solo travelers vs. family travelers.csv
```

## How to Reproduce

1. **Data processing** — Run `data-processing.ipynb` to clean the raw CSV and export the 3 normalized tables to `data/processed/`.

2. **Create the database** — Open `sql-scripts/create-schema.sql` in MySQL Workbench and execute it to create `titanic_db` with 3 tables.

3. **Import data** — Use MySQL Workbench's Table Data Import Wizard. Import in order:
   - `ticket_class.csv` (no foreign keys)
   - `port.csv` (no foreign keys)
   - `passengers.csv` (has foreign keys)

4. **Run queries** — Execute `sql-scripts/queries.sql` in MySQL Workbench. Export each result set to `data/query-results/`.

5. **View the report** — Run `main.ipynb` to load query results and generate all visualizations.

## Tools

- **Python** — Pandas, Matplotlib, Seaborn
- **MySQL** — MySQL Workbench
- **Jupyter Notebooks**

## Data Source

[Titanic - Machine Learning from Disaster](https://www.kaggle.com/c/titanic) (Kaggle)
