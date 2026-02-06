import pandas as pd
from db_config import engine

# Load CSVs (FIXED PATHS)

dim_patient = pd.read_csv(
    r"C:\Users\MI\OneDrive\Desktop\Hospital_Analytics\data\raw\dim_patient.csv"
)

dim_doctor = pd.read_csv(
    r"C:\Users\MI\OneDrive\Desktop\Hospital_Analytics\data\raw\dim_doctor.csv"
)

fact_admissions = pd.read_csv(
    r"C:\Users\MI\OneDrive\Desktop\Hospital_Analytics\data\raw\fact_admissions.csv"
)

# Transform example

fact_admissions["admit_datetime"] = pd.to_datetime(
    fact_admissions["admit_datetime"]
)

# Load into MySQL

dim_patient.to_sql(
    "dim_patient",
    engine,
    if_exists="replace",
    index=False
)

dim_doctor.to_sql(
    "dim_doctor",
    engine,
    if_exists="replace",
    index=False
)

fact_admissions.to_sql(
    "fact_admissions",   
    engine,
    if_exists="replace",
    index=False
)

print("ETL Completed ")
