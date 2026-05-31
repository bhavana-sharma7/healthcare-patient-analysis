USE healthcare_db;

-- 1. Total admissions by medical condition
SELECT medical_condition, COUNT(*) AS total_admissions
FROM admissions
GROUP BY medical_condition
ORDER BY total_admissions DESC;

-- 2. Average age per medical condition
SELECT a.medical_condition, ROUND(AVG(p.age), 1) AS avg_age
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
GROUP BY a.medical_condition;

-- 3. Gender distribution
SELECT gender, COUNT(*) AS count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM patients), 1) AS percentage
FROM patients
GROUP BY gender;



-- 4. Total billing by medical condition
SELECT a.medical_condition,
       ROUND(SUM(b.billing_amount), 2) AS total_revenue
FROM admissions a
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY a.medical_condition
ORDER BY total_revenue DESC;

-- 5. Average length of stay per condition
SELECT medical_condition,
       ROUND(AVG(DATEDIFF(discharge_date, admit_date)), 1) AS avg_stay_days
FROM admissions
GROUP BY medical_condition;

-- 6. Revenue by insurance provider
SELECT b.insurance_provider,
       COUNT(*) AS total_claims,
       ROUND(SUM(b.billing_amount), 2) AS total_billed
FROM billing b
JOIN admissions a ON b.admission_id = a.admission_id
GROUP BY b.insurance_provider
ORDER BY total_billed DESC;

-- 7. Admission type vs average bill
SELECT admission_type,
       COUNT(*) AS total,
       ROUND(AVG(b.billing_amount), 2) AS avg_bill
FROM admissions a
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY admission_type;


-- 8. Running total of monthly admissions
SELECT
  DATE_FORMAT(admit_date, '%Y-%m') AS month,
  COUNT(*) AS monthly_admissions,
  SUM(COUNT(*)) OVER (ORDER BY DATE_FORMAT(admit_date, '%Y-%m')) AS running_total
FROM admissions
GROUP BY month;

-- 9. Rank medical conditions by average billing
SELECT
  medical_condition,
  ROUND(AVG(b.billing_amount), 2) AS avg_billing,
  RANK() OVER (ORDER BY AVG(b.billing_amount) DESC) AS billing_rank
FROM admissions a
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY medical_condition;

-- 10. Month over month admission growth
WITH monthly AS (
  SELECT DATE_FORMAT(admit_date, '%Y-%m') AS month,
         COUNT(*) AS admissions
  FROM admissions
  GROUP BY month
)
SELECT month, admissions,
       LAG(admissions) OVER (ORDER BY month) AS prev_month,
       ROUND((admissions - LAG(admissions) OVER (ORDER BY month)) * 100.0
             / LAG(admissions) OVER (ORDER BY month), 1) AS growth_pct
FROM monthly;

-- 11. Top 3 diagnoses per admission type
WITH ranked AS (
  SELECT admission_type, medical_condition,
         COUNT(*) AS total,
         ROW_NUMBER() OVER (PARTITION BY admission_type
                            ORDER BY COUNT(*) DESC) AS rn
  FROM admissions
  GROUP BY admission_type, medical_condition
)
SELECT admission_type, medical_condition, total
FROM ranked WHERE rn <= 3;

-- 12. Patients above average billing
WITH avg_bill AS (
  SELECT AVG(billing_amount) AS avg_amount FROM billing
)
SELECT p.name, p.age, a.medical_condition, b.billing_amount
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN billing b ON a.admission_id = b.admission_id
WHERE b.billing_amount > (SELECT avg_amount FROM avg_bill)
ORDER BY b.billing_amount DESC
LIMIT 20;

-- 13. Hospital performance comparison
SELECT a.hospital,
       COUNT(*) AS total_patients,
       ROUND(AVG(b.billing_amount), 2) AS avg_billing,
       ROUND(AVG(DATEDIFF(a.discharge_date, a.admit_date)), 1) AS avg_stay
FROM admissions a
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY a.hospital;

-- 14. Blood type distribution by medical condition
SELECT a.medical_condition, p.blood_type, COUNT(*) AS count
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
GROUP BY a.medical_condition, p.blood_type
ORDER BY a.medical_condition, count DESC;

-- 15. Cumulative revenue by month
SELECT
  DATE_FORMAT(a.admit_date, '%Y-%m') AS month,
  ROUND(SUM(b.billing_amount), 2) AS monthly_revenue,
  ROUND(SUM(SUM(b.billing_amount)) OVER
        (ORDER BY DATE_FORMAT(a.admit_date, '%Y-%m')), 2) AS cumulative_revenue
FROM admissions a
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY month;




