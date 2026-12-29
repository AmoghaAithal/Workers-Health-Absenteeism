# HR Analytics: Employee Absenteeism Dashboard

An analysis of 740 employee absence records using SQL Server and Power BI. It shows when working time is lost, which reasons cost the most time, and where HR should focus to reduce it.

![Absenteeism dashboard](Dashboard.png)

## Purpose

Counting absences shows how often people are away, but not how much working time the company loses. This project looks at both, so HR can tell frequent short absences apart from the less frequent ones that cost the most hours.

## Data

- **Source:** [Absenteeism at Work, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/445/absenteeism+at+work)
- **Background:** absence records from a courier company in Brazil, July 2007 to July 2010
- **Size:** 740 records, where each row is one absence

## Tools

- **SQL Server:** joined the absence records with the reason names, selected the columns needed, and added season and BMI groups
- **Power BI:** built the interactive dashboard, with a season slicer that filters the charts

## Business Questions and Answers

| Question | Answer |
|---|---|
| How much working time is lost? | 5,124 hours across 740 absences, an average of 6.92 hours per absence |
| Which months lose the most time? | March (765 hours) and July (734 hours) |
| Which weekdays lose the most time? | Monday has the most lost hours (29%) and Thursday the least (11%) |
| Does absence differ by season? | March to May has the most lost hours (1,647) and December to February the least (930) |
| What are the most common reasons? | Medical consultations (149 absences) and dental consultations (112) |
| Which reasons cost the most time? | Muscle and joint problems (842 hours) and injuries (729 hours) |
| What is the health profile of the absences? | 7% belong to smokers, 57% to social drinkers, and 64% to people who are overweight or obese |

**Main finding:** the most common reasons are not the most costly ones. Medical and dental consultations make up 35% of absences but only 15% of lost hours. Muscle and joint problems and injuries make up 13% of absences but 31% of lost hours.

## Recommendations

1. **Start with muscle and joint problems and injuries.** Check workstations and lifting practices, and strengthen safety training.
2. **Make short medical visits easier to fit around work.** Offer flexible hours, or partner with a nearby clinic.
3. **Plan cover for Mondays, March and July,** when the most hours are lost.
4. **Follow up early on unjustified absences,** which account for 33 absences and 240 hours.

## Limitations

- The data shows the recorded reason for each absence, not what led to it. The recommendations are areas to test, not proven fixes.
- The original dataset covers 36 employees, so many records belong to the same people. The results describe absences, not individual employees.
- March includes two very long absences (112 and 104 hours), which raise its total.
- Season names follow the Northern Hemisphere calendar (for example, spring is March to May). Seasons in Brazil are the opposite.

## Files

| File | Description |
|---|---|
| `Absenteeism_Dashboard.pbix` | Power BI dashboard |
| `Health & Absenteeism.sql` | SQL query that prepares the data for the dashboard |
| `Dashboard.png` | Screenshot of the dashboard |
