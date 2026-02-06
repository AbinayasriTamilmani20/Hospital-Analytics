SELECT COUNT(*) FROM dim_doctor;
SELECT COUNT(*) FROM dim_patient;
SELECT COUNT(*) FROM fact_admissions;
SELECT COUNT(*) FROM fact_bed_utilization;
SELECT COUNT(*) FROM fact_doctor_schedule;
SELECT COUNT(*) FROM fact_procedures;

# Test Relationships (Joins)

SELECT 
    d.doctor_name,
    d.department,
    s.shift_hours,
    s.booked_hours
FROM dim_doctor d
JOIN fact_doctor_schedule s
ON d.doctor_id = s.doctor_id
LIMIT 10;



# Core KPI Analysis (SQL)

# KPI 1 — Total Admissions

SELECT COUNT(*) AS total_admissions
FROM fact_admissions;

# KPI 2 Admissions by Department

SELECT 
    department,
    COUNT(*) AS admissions
FROM fact_admissions
GROUP BY department
ORDER BY admissions DESC;

# KPI 3 — Average Length of Stay (ALOS)

SELECT 
    AVG(DATEDIFF(discharge_datetime, admit_datetime)) 
    AS avg_length_of_stay_days
FROM fact_admissions;

# KPI 4 — Bed Occupancy Rate

SELECT 
    department,
    COUNT(CASE WHEN occupancy_status = 'Occupied' THEN 1 END) 
    * 100.0 / COUNT(*) AS occupancy_rate_pct
FROM fact_bed_utilization
GROUP BY department;

# KPI 5 — Emergency vs Scheduled Cases

SELECT 
    admission_type,
    COUNT(*) AS cases_count
FROM fact_admissions
GROUP BY admission_type;

# KPI 6 — Doctor Utilization %
SELECT 
    d.doctor_name,
    d.department,
    ROUND((s.booked_hours / s.shift_hours) * 100,2) 
    AS utilization_pct
FROM fact_doctor_schedule s
JOIN dim_doctor d
ON s.doctor_id = d.doctor_id
ORDER BY utilization_pct DESC;

# KPI 7 — Revenue / Cost per Department

SELECT 
    department,
    SUM(total_cost) AS total_revenue,
    AVG(total_cost) AS avg_cost_per_patient
FROM fact_admissions
GROUP BY department
ORDER BY total_revenue DESC;


# KPI 8 — Procedure Volume

SELECT 
    procedure_name,
    COUNT(*) AS procedure_count
FROM fact_procedures
GROUP BY procedure_name
ORDER BY procedure_count DESC;

# KPI 9 — Patient Outcomes

SELECT 
    outcome,
    COUNT(*) AS patient_count
FROM fact_admissions
GROUP BY outcome;

##Trend Analysis

### Monthly Admissions Trend

SELECT 
    DATE_FORMAT(admit_datetime,'%Y-%m') AS month,
    COUNT(*) AS admissions
FROM fact_admissions
GROUP BY month
ORDER BY month;

# Daily Peak Admissions

SELECT 
    DAYNAME(admit_datetime) AS day,
    COUNT(*) AS admissions
FROM fact_admissions
GROUP BY day
ORDER BY admissions DESC;

# Branch Comparison
SELECT 
    branch,
    COUNT(*) AS admissions,
    SUM(total_cost) AS revenue
FROM fact_admissions
GROUP BY branch
ORDER BY revenue DESC;

# Demographic Analysis
SELECT 
    p.gender,
    COUNT(*) AS admissions
FROM fact_admissions a
JOIN dim_patient p
ON a.patient_id = p.patient_id
GROUP BY p.gender;

# Admissions by Age Group
SELECT 
    CASE 
        WHEN age < 18 THEN 'Child'
        WHEN age BETWEEN 18 AND 40 THEN 'Young Adult'
        WHEN age BETWEEN 41 AND 60 THEN 'Middle Age'
        ELSE 'Senior'
    END AS age_group,
    COUNT(*) AS patients
FROM dim_patient
GROUP BY age_group;








