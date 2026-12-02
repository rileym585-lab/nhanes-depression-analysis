-- 1. Overall PHQ-9 Score Summary

SELECT
    COUNT(*) AS total_participants,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9,
    ROUND(STDDEV(phq9_score)::numeric, 2) AS standard_deviation,
    MIN(phq9_score) AS minimum_score,
    MAX(phq9_score) AS maximum_score,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY phq9_score) AS median_score
FROM nhanes_analysis;

-- 2. Distribution of PHQ-9 Scores

SELECT
    phq9_score,
    COUNT(*) AS participant_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM nhanes_analysis
GROUP BY phq9_score
ORDER BY phq9_score;

-- 3. Most Common PHQ-9 Scores

SELECT
    phq9_score,
    COUNT(*) AS participant_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM nhanes_analysis), 2) AS percentage
FROM nhanes_analysis
GROUP BY phq9_score
ORDER BY participant_count DESC
LIMIT 10;

-- 4. Age Summary

SELECT
    ROUND(AVG(ridageyr)::numeric, 1) AS average_age,
    MIN(ridageyr) AS youngest_age,
    MAX(ridageyr) AS oldest_age
FROM nhanes_analysis;

-- 5. Average PHQ-9 Score by Age Group

SELECT
    CASE
        WHEN ridageyr BETWEEN 18 AND 29 THEN '18-29'
        WHEN ridageyr BETWEEN 30 AND 44 THEN '30-44'
        WHEN ridageyr BETWEEN 45 AND 59 THEN '45-59'
        WHEN ridageyr BETWEEN 60 AND 80 THEN '60-80'
    END AS age_group,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
GROUP BY age_group
ORDER BY MIN(ridageyr);

-- 6. Average PHQ-9 Score by Gender

SELECT
    riagendr AS gender,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
GROUP BY riagendr
ORDER BY riagendr;

-- 7. Average PHQ-9 Score by Race/Ethnicity

SELECT
    ridreth3 AS race_ethnicity,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
GROUP BY ridreth3
ORDER BY average_phq9 DESC;

-- 8. Average PHQ-9 Score by Education Level

SELECT
    dmdeduc2 AS education_level,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
WHERE dmdeduc2 IS NOT NULL
GROUP BY dmdeduc2
ORDER BY average_phq9 DESC;

-- 9. Average PHQ-9 Score by Income-to-Poverty Ratio

SELECT
    CASE
        WHEN indfmpir < 1 THEN 'Below poverty line'
        WHEN indfmpir < 2 THEN '1 to 2 times poverty'
        WHEN indfmpir < 4 THEN '2 to 4 times poverty'
        WHEN indfmpir >= 4 THEN '4+ times poverty'
    END AS income_group,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
WHERE indfmpir IS NOT NULL
GROUP BY income_group
ORDER BY MIN(indfmpir);

-- 10. Average PHQ-9 Score by Weekday Sleep Duration

SELECT
    CASE
        WHEN sld012 < 6 THEN 'Less than 6 hours'
        WHEN sld012 < 7 THEN '6 to less than 7 hours'
        WHEN sld012 < 8 THEN '7 to less than 8 hours'
        WHEN sld012 < 9 THEN '8 to less than 9 hours'
        WHEN sld012 >= 9 THEN '9+ hours'
    END AS sleep_group,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
WHERE sld012 IS NOT NULL
GROUP BY sleep_group
ORDER BY MIN(sld012);

-- 11. Average PHQ-9 Score by Daily Physical Activity

SELECT
    CASE
        WHEN total_activity_minutes_per_day < 30 THEN 'Less than 30 minutes'
        WHEN total_activity_minutes_per_day < 60 THEN '30 to 59 minutes'
        WHEN total_activity_minutes_per_day < 120 THEN '60 to 119 minutes'
        WHEN total_activity_minutes_per_day >= 120 THEN '120+ minutes'
    END AS activity_group,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
WHERE total_activity_minutes_per_day IS NOT NULL
GROUP BY activity_group
ORDER BY MIN(total_activity_minutes_per_day);

-- 12. Average PHQ-9 Score by Weekend Sleep Duration

SELECT
    CASE
        WHEN sld013 < 6 THEN 'Less than 6 hours'
        WHEN sld013 < 7 THEN '6 to less than 7 hours'
        WHEN sld013 < 8 THEN '7 to less than 8 hours'
        WHEN sld013 < 9 THEN '8 to less than 9 hours'
        WHEN sld013 >= 9 THEN '9+ hours'
    END AS sleep_group,
    COUNT(*) AS participant_count,
    ROUND(AVG(phq9_score)::numeric, 2) AS average_phq9
FROM nhanes_analysis
WHERE sld013 IS NOT NULL
GROUP BY sleep_group
ORDER BY MIN(sld013);

-- 13. Complete Cases for Regression Analysis

SELECT
    COUNT(*) AS total_participants,
    COUNT(*) FILTER (
        WHERE ridageyr IS NOT NULL
          AND riagendr IS NOT NULL
          AND ridreth3 IS NOT NULL
          AND dmdeduc2 IS NOT NULL
          AND indfmpir IS NOT NULL
          AND sld012 IS NOT NULL
          AND total_activity_minutes_per_day IS NOT NULL
    ) AS complete_cases
FROM nhanes_analysis;