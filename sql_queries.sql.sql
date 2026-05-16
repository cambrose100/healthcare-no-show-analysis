-- Healthcare Appointment No-Show Analysis
-- SQL Queries
-- Author: Cyrene


-- Overall appointment no-show rate 

SELECT
COUNT(*) AS total_appointments,
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) AS no_shows,
ROUND(SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS no_show_rate_percent
FROM appointments;

-- No-show rates by gender 

SELECT
gender,
COUNT(*) AS total,
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) AS no_shows,
ROUND(SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS no_show_rate
FROM appointments
GROUP BY gender;

-- No-show rates by age group 

SELECT
CASE
WHEN age < 18 THEN 'Child'
WHEN age BETWEEN 18 AND 35 THEN 'Young Adult'
WHEN age BETWEEN 36 AND 55 THEN 'Adult'
ELSE 'Senior'
END AS age_group,
COUNT(*) AS total,
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) AS no_shows,
ROUND(SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS no_show_rate
FROM appointments
GROUP BY age_group
ORDER BY no_show_rate DESC;

-- Impact of SMS reminders on no-show rates 

SELECT
sms_received,
COUNT(*) AS total_appointments,
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) AS no_shows,
ROUND(
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
2
) AS no_show_rate
FROM appointments
GROUP BY sms_received;

-- No-show behavior by age group and SMS reminder status

SELECT
CASE
WHEN age < 18 THEN 'Child'
WHEN age BETWEEN 18 AND 35 THEN 'Young Adult'
WHEN age BETWEEN 36 AND 55 THEN 'Adult'
ELSE 'Senior'
END AS age_group,

sms_received,

COUNT(*) AS total_appointments,

ROUND(
SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
2
) AS no_show_rate

FROM appointments

GROUP BY age_group, sms_received

ORDER BY age_group, sms_received;
