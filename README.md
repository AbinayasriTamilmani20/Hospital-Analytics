# **Hospital Analytics Problem Description**

**Project Title**

**Hospital Utilization and Patient Outcomes Dashboard**

This project is an end-to-end Healthcare Analytics solution designed to monitor, analyze, and optimize hospital operations using data-driven insights.

It integrates data from multiple hospital departments and transforms raw operational data into interactive dashboards and analytical reports to support clinical, administrative, and financial decision-making.

The system enables hospital management to track patient flow, resource utilization, doctor workload, treatment outcomes, and cost efficiency in real time.

**Problem Statement**

Hospitals generate massive volumes of data daily admissions, discharges, procedures, bed usage, billing, and staffing. However, this data often remains Scattered across systems, Under utilized for decision-making, Difficult to visualize and lacking predictive insights

As a result, hospitals face Bed shortages, Doctor overutilization, Treatment delays, High operational costs and Poor patient outcome tracking

---

# Solution Architecture

### 🔹 BI Tool

       Power BI - Interactive dashboard & visualization

### 🔹 Database

       MySQL - Central data warehouse

### 🔹 Data Storage

       Local system (No public cloud)

# Dataset Structure

## Tables

* `dim_patient` — Demographics, insurance
* `dim_doctor` — Doctor details, departments
* `fact_admissions` — Admission & discharge records
* `fact_bed_utilization` — Bed occupancy tracking
* `fact_doctor_schedule` — Doctor workload
* `fact_procedures` — Procedures & costs

---

# Core KPIs Implemented

| KPI                       | Description             |
| ------------------------- | ----------------------- |
| Average Length of Stay    | Patient stay duration   |
| Bed Occupancy Rate        | % beds occupied         |
| Admissions & Discharges   | Patient flow            |
| Readmission Rate (30-day) | Quality metric          |
| Procedure Volume          | Treatment load          |
| Emergency vs Scheduled    | Case mix                |
| Doctor Utilization %      | Workload analysis       |
| Cost per Patient          | Financial metric        |
| Patient Outcomes          | Recovery classification |

---

#  Analytics Features

* Daily / Weekly / Monthly / Quarterly trends
* Department comparison
* Branch comparison
* Peak admission hours
* Resource shortage alerts

# **Tools & Technologies**

* Power BI
* MySQL
* Python
* Pandas
* DAX

---

#
