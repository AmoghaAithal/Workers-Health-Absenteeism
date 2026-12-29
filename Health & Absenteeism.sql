SELECT a.ID, r.Reason,a.Month_of_absence,a.Body_mass_index,

CASE
WHEN Month_of_Absence IN (12,1,2) THEN 'Winter'
WHEN Month_of_Absence IN (3,4,5) THEN 'Spring'
WHEN Month_of_Absence IN (6,7,8) THEN 'Summer'
WHEN Month_of_Absence IN (9,10,11) THEN 'Fall'
ELSE 'Unknown' END AS Season_Names,

CASE
WHEN Body_mass_index < 18.5 THEN 'Underweight'
WHEN Body_mass_index < 25 THEN 'Healthy'
WHEN Body_mass_index < 30 THEN 'Overweight'
WHEN Body_mass_index >= 30 THEN 'Obese'
ELSE 'Unknown' END AS BMI_Category,

a.Month_of_absence,a.Day_of_the_week,a.Seasons,a.Transportation_expense,a.Education,a.Son,
a.Social_drinker,a.Social_smoker,a.Pet,a.Disciplinary_failure,a.Age,a.Work_load_Average_day,a.Absenteeism_time_in_hours
FROM Absenteeism_at_work a
left join Reasons r
ON a.Reason_for_absence = r.Number;
