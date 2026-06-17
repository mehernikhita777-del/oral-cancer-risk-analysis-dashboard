CREATE DATABASE oral_cancer_analysis;
USE oral_cancer_analysis;

CREATE TABLE patients (
    Patient_ID VARCHAR(10),
    Age INT,
    Gender VARCHAR(5),
    Tobacco_Usage VARCHAR(10),
    Smoking_Years INT,
    Alcohol_Usage VARCHAR(10),
    Family_History VARCHAR(10),
    Oral_Lesions VARCHAR(10),
    HPV_Status VARCHAR(20),
    Diet_Quality VARCHAR(20),
    BMI FLOAT,
    Cancer_Risk VARCHAR(20),
    Age_Group VARCHAR(20)
);

UPDATE patients
SET Age_Group =
CASE
    WHEN Age < 30 THEN 'Young'
    WHEN Age BETWEEN 30 AND 50 THEN 'Middle'
    ELSE 'Old'
END;

SELECT Cancer_Risk, COUNT(*) FROM patients 
GROUP BY Cancer_Risk;

SELECT Tobacco_Usage, Cancer_Risk, COUNT(*) FROM patients 
GROUP BY Tobacco_Usage, Cancer_Risk;

SELECT Alcohol_Usage, Cancer_Risk, COUNT(*) FROM patients 
GROUP BY Alcohol_Usage, Cancer_Risk;

SELECT HPV_Status, Cancer_Risk, COUNT(*) FROM patients
 GROUP BY HPV_Status, Cancer_Risk;

SELECT Family_History, Cancer_Risk, COUNT(*) FROM patients
 GROUP BY Family_History, Cancer_Risk;

SELECT Oral_Lesions, Cancer_Risk, COUNT(*) FROM patients 
GROUP BY Oral_Lesions, Cancer_Risk;

SELECT Cancer_Risk, AVG(BMI) FROM patients 
GROUP BY Cancer_Risk;

#Top 10 longest smokers
SELECT Patient_ID, Age, Smoking_Years, Cancer_Risk
FROM patients
ORDER BY Smoking_Years DESC
LIMIT 10;

#High-risk patients with tobacco and alcohol usage
SELECT COUNT(*) AS High_Risk_Count
FROM patients
WHERE Tobacco_Usage = 'Yes'
AND Alcohol_Usage = 'Yes'
AND Cancer_Risk = 'High';

#Average age by cancer risk
SELECT Cancer_Risk, AVG(Age) AS Avg_Age
FROM patients
GROUP BY Cancer_Risk;
