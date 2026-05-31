# Healthcare Patient Operations Analysis

## Overview
End-to-end data analysis project on 55,500+ hospital patient records using MySQL, Python, and Google Looker Studio.

## Tools Used
- Python (Pandas) — data loading and transformation
- MySQL — relational database design and SQL analysis
- Google Looker Studio — interactive dashboard

## Dataset
- Source: Kaggle — Healthcare Dataset by Prasad Patil
- Records: 55,500 patients
- Fields: Age, Gender, Medical Condition, Admission Type, Billing Amount, Insurance Provider, Hospital

## Database Design
3 linked tables: patients, admissions, billing

## SQL Analysis (15 Queries)
- Basic: admissions by condition, gender distribution, average age
- Intermediate: multi-table joins, revenue by insurance, length of stay
- Advanced: CTEs, window functions (RANK, LAG, ROW_NUMBER, running totals)

## Key Findings
- Total revenue: $1.41 billion across 55,500 patients
- Average billing per patient: $25,539
- Admission type billing is nearly identical (~$25,500) across Urgent, Emergency and Elective
- Equal gender distribution: 50% Male, 50% Female

## Dashboard
[View Live Dashboard](https://datastudio.google.com/reporting/907f1045-d629-469c-9808-adab35096302)

## Project Structure
healthcare-patient-analysis/
├── data/ → raw CSV
├── sql/ → 15 SQL query files
├── python/ → data_loader.ipynb
├── dashboard/ → screenshot
└── README.md
