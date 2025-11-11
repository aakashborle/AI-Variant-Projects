create database healthcare;
use healthcare;

-- total Patient
SELECT COUNT('Patient ID') AS TotalPatients
FROM Patient;

-- Total Doctors
select count('Doctor Id') as TotalDoctors
from doctor;

-- Total Visits
SELECT COUNT('Visit ID') AS TotalVisits
FROM Visits;

-- Avg age of Patient

SELECT AVG(Age) AS AvgPatientAge
FROM Patient;

-- Top 5 Diagnosed Conditions
SELECT Diagnosis, COUNT(*) AS DiagnosisCount
FROM Visits
GROUP BY Diagnosis
ORDER BY DiagnosisCount DESC
LIMIT 5;

-- Follow-Up Rate (%)

SELECT 
    (SUM(CASE WHEN TRIM(LOWER(`Follow Up Required`)) = 
    'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS FollowUpRate
FROM Visits;


-- Average Treatment Cost Per Visit
select round(avg(Cost),2) as Avg_treatment_cost
from treatment;

ALTER TABLE `Lab Result` RENAME TO `LabResult`;


-- Total Lab Tests Conducted
Select COUNT('Lab Result ID') AS TotalLabTests
From LabResult;

-- Percentage of Abnormal Lab Results
Select
    (SUM(CASE WHEN TRIM(LOWER(`Test Result`)) =
    'abnormal' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS AbnormalResultPercentage
FROM LabResult; 

-- doctor workload
SELECT 
    ROUND(AVG(PatientCount), 2) AS AvgPatientsPerDoctor
FROM (
    SELECT `Doctor ID`, COUNT(DISTINCT `Patient ID`) AS PatientCount
    FROM Visits
    GROUP BY `Doctor ID`
) AS DoctorWorkload;


-- Total revenue
SELECT 
SUM(Cost)AS TotalRevenue
FROM Treatment;

