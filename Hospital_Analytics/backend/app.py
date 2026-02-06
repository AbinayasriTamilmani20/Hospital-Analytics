from flask import Flask, jsonify
from db_config import engine
import pandas as pd

app = Flask(__name__)

# Route 1 — Total Admissions
@app.route("/admissions")
def admissions():
    query = """
        SELECT COUNT(*) AS total_admissions
        FROM fact_admissions
    """
    df = pd.read_sql(query, engine)
    return jsonify(df.to_dict(orient="records"))

# Route 2 — Bed Occupancy
@app.route("/bed_occupancy")
def bed_occupancy():
    query = """
        SELECT department,
               COUNT(*) AS occupied_beds
        FROM fact_bed_utilization
        WHERE occupancy_status = 'Occupied'
        GROUP BY department
    """
    df = pd.read_sql(query, engine)
    return jsonify(df.to_dict(orient="records"))

if __name__ == "__main__":
    app.run(debug=True)
