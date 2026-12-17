--  Q1 Total Discharges
SELECT COUNT(*) Total_Disharges
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE'

-- Q2 Average daily discharge rate
-- It is the total discharges divided by the total length of stay
SELECT(
SELECT COUNT(*) Total_Disharges
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE'
)/(SELECT SUM(DURATION_OF_STAY) AS Total_length_of_stay
FROM vw_AdmissionData)

-- Casting this
SELECT
	CAST(
		CAST((SELECT COUNT(*) Total_Disharges
		FROM vw_AdmissionData
		WHERE OUTCOME = 'DISCHARGE'
		) AS FLOAT)/
		CAST((SELECT SUM(DURATION_OF_STAY) AS Total_length_of_stay
		FROM vw_AdmissionData) AS FLOAT)
	AS DECIMAL(10,2) )* 100 AS Avg_DailyDischargeRate

-- Avoiding Subquery
SELECT
	ROUND(SUM(CASE WHEN OUTCOME = 'DISCHARGE' THEN 1.0 ELSE 0.0 END)/
	SUM(DURATION_OF_STAY), 2) * 100 AS Avg_DischargeRate
FROM vw_AdmissionData

-- Q3 Average Length of Stay (ALOS)
-- It is the total length of stay divided by the total discharges
-- Reverse of Q2
SELECT ROUND(SUM(DURATION_OF_STAY)/SUM(CASE WHEN OUTCOME = 'DISCHARGE' THEN 1.0 ELSE 0.0 END),0) AS Avg_length_of_stay
FROM vw_AdmissionData

-- Q4 Distribution of discharges by age group
SELECT
	CASE
		WHEN AGE < 16 THEN 'Pediatric'
		WHEN AGE < 65 THEN 'Adult'
		WHEN AGE >= 65 THEN 'Senior Citizen'
		ELSE 'Unknown'
	END AS Age_Group, COUNT(*) AS Distribution
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE'
GROUP BY CASE
		WHEN AGE < 16 THEN 'Pediatric'
		WHEN AGE < 65 THEN 'Adult'
		WHEN AGE >= 65 THEN 'Senior Citizen'
		ELSE 'Unknown'
	END
ORDER BY 2 DESC

-- Q5 Distribution of disharges by gender
SELECT GENDER, COUNT(*) AS Gender_Distribution 
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE'
GROUP BY GENDER
ORDER BY 2 DESC

-- Q6 Distribution of discharge by the day of the week
SELECT DATEPART(WEEKDAY,D_O_D) AS Day_of_the_Week, COUNT(*) AS Distribution
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE' AND D_O_D IS NOT NULL
GROUP BY DATEPART(WEEKDAY,D_O_D)
ORDER BY 2 DESC

-- Getting weekday name
SELECT FORMAT(D_O_D,'ddd') AS Day_of_the_Week, COUNT(*) AS Distribution
FROM vw_AdmissionData
WHERE OUTCOME = 'DISCHARGE' AND D_O_D IS NOT NULL
GROUP BY FORMAT(D_O_D,'ddd')
ORDER BY 2 DESC