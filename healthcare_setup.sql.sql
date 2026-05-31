CREATE DATABASE healthcare_db;
USE healthcare_db;
USE healthcare_db;


CREATE TABLE patients (
  patient_id    INT PRIMARY KEY AUTO_INCREMENT,
  name          VARCHAR(100),
  age           INT,
  gender        VARCHAR(10),
  blood_type    VARCHAR(5)
);

CREATE TABLE admissions (
  admission_id      INT PRIMARY KEY AUTO_INCREMENT,
  patient_id        INT,
  hospital          VARCHAR(100),
  doctor            VARCHAR(100),
  admission_type    VARCHAR(20),
  admit_date        DATE,
  discharge_date    DATE,
  medical_condition VARCHAR(100),
  room_number       INT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

CREATE TABLE billing (
  billing_id         INT PRIMARY KEY AUTO_INCREMENT,
  admission_id       INT,
  billing_amount     DECIMAL(10,2),
  insurance_provider VARCHAR(50),
  FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);


USE healthcare_db;
SELECT * FROM patients LIMIT 5;
