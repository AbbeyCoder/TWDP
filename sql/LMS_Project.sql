-- TWDP SQL coursework: hospital patients and doctors (SQL Server / T-SQL)
-- Corrected copy prepared 21 Dec 2026. Original coursework file kept private.
-- Corrections are listed in README.md in this repository.

SELECT * FROM Doctors;
SELECT * FROM Patients;

-- Retrieve all patients from Lagos.
SELECT *
FROM Patients
WHERE City = 'Lagos';

-- Find all patients with a length of stay greater than 5 days.
SELECT *
FROM Patients
WHERE Length_of_Stay > 5;

-- Find patients whose age is between 30 and 50 years.
SELECT *
FROM Patients
WHERE Age BETWEEN 30 AND 50;

-- Retrieve all female patients from Lagos who were admitted through Emergency admission. 
SELECT *
FROM Patients
WHERE Gender = 'Female' AND City = 'Lagos' AND Admission_Type = 'Emergency';

-- Retrieve all patients who have Diabetes OR Hypertension.
SELECT *
FROM Patients
WHERE Condition = 'Diabetes' OR Condition = 'Hypertension';

-- Find the 3 patients with the longest hospital stays, displaying them from longest to shortest stay.
SELECT TOP 3 *
FROM Patients
ORDER BY Length_of_Stay DESC;

-- List all unique cities represented in the dataset. 
SELECT
	DISTINCT (City) AS unique_city
FROM Patients;

-- Count the total number of patients. 
SELECT 
	COUNT(*) AS total_count
FROM Patients;

-- Calculate the average patient age. 
SELECT 
	AVG(Age) AS avg_age
FROM Patients;

-- Count the number of patients for each medical condition
SELECT 
	Condition,
	COUNT(*) AS total_count
FROM Patients
GROUP BY Condition;

--Display each patient’s full name in uppercase. 
SELECT 
	UPPER(Patient_Name) AS patient_name
FROM Patients;

-- Display each patient’s full name in lowercase. 
SELECT 
	LOWER(Patient_name) AS patient_name
FROM Patients;

-- Create a new column that combines the Patient ID and Patient Name into one value. 
SELECT
	CONCAT(Patient_ID, ' ', Patient_Name) AS patient_details
FROM Patients;

-- Find all patients who were admitted after January 15, 2026.
SELECT *
FROM Patients
WHERE Admission_Date > '2026-01-15';
	
-- Display the year and month in which each patient was admitted
SELECT 
	Patient_Name,
	Year(Admission_Date) AS year_admitted,
	DATENAME(Month, Admission_Date) AS month_admitted
FROM Patients;

-- Calculate the average length of stay for each admission type. 
SELECT 
	Admission_Type,
	AVG(Length_of_stay) AS avg_stay
FROM Patients
GROUP BY Admission_Type;

-- Find the admission types with an average length of stay greater than 4 days. 
SELECT
	Admission_Type,
	AVG(Length_of_Stay) AS avg_stay
FROM Patients
GROUP BY Admission_Type
HAVING AVG(Length_of_Stay) > 4;

-- Classify patients as Young (under 40), Middle-aged (40–59), or Senior (60 and above). 
SELECT *,
	CASE
		WHEN Age < 40 THEN 'Young'
		WHEN Age <= 59 THEN 'Middle'
		ELSE 'Senior'
	END AS patients_age
FROM Patients;

-- Count the number of patients in each age group. 
SELECT
	CASE
		WHEN Age < 40 THEN 'Young'
		WHEN Age <= 59 THEN 'Middle'
		ELSE 'Senior'
	END AS patients_age,
	COUNT(*) AS total_count
FROM Patients
GROUP BY 
	CASE
		WHEN Age < 40 THEN 'Young'
		WHEN Age <= 59 THEN 'Middle'
	ELSE 'Senior'
END;

-- Classify patients as Short Stay (3 days or less) or Long Stay (more than 3 days).
SELECT *,
	CASE
		WHEN Length_of_Stay <= 3 THEN 'Short Stay'
		ELSE 'Long Stay'
	END AS stay_period
FROM Patients;

-- Find the medical conditions with more than 1 patient
SELECT 
	Condition,
	COUNT(*) AS condition_count
FROM Patients
GROUP BY Condition
HAVING COUNT(*) > 1;

-- Join the Patients and Doctors tables to display each patient’s name and their doctor’s specialization. 
SELECT *
FROM Doctors d
FULL JOIN Patients p
ON d.Doctor_ID = p.Doctor_ID; 

-- Find all patients treated by doctors specializing in Internal Medicine. 
SELECT *
FROM Doctors d
FULL JOIN Patients p
ON d.Doctor_ID = p.Doctor_ID
WHERE Specialization IN ('Internal Medicine');

-- Calculate the average length of stay for patients treated by each doctor. 
SELECT Doctor_Name,
	AVG(p.Length_of_Stay) AS avg_stay
FROM Doctors d
FULL JOIN Patients p
ON d.Doctor_ID = p.Doctor_ID
GROUP BY Doctor_Name;

-- Identify the doctor who has treated the highest number of patients.
SELECT 
	TOP 1 d.Doctor_Name,
	COUNT(p.Patient_ID) AS total_patient
FROM Doctors d
LEFT JOIN Patients p
ON d.Doctor_ID = p.Doctor_ID
GROUP BY d.Doctor_Name
ORDER BY total_patient DESC;

