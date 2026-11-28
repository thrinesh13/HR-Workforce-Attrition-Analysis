-- SQLBook: Code
-- Creates the raw table that holds the source CSV as loaded

CREATE SCHEMA IF NOT EXISTS raw;

DROP TABLE IF EXISTS raw.employee_attrition CASCADE;  -- CASCADE also drops any dependent views

CREATE TABLE raw.employee_attrition (
    source_row_id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- row order in the CSV (no employee ID exists in the source)
    satisfaction_level   NUMERIC(3,2),  -- satisfactoryLevel      (0 to 1)
    last_evaluation      NUMERIC(3,2),  -- lastEvaluation         (0 to 1)
    number_of_projects   SMALLINT,      -- numberOfProjects
    avg_monthly_hours    SMALLINT,      -- avgMonthlyHours
    tenure_years         SMALLINT,      -- timeSpent.company
    work_accident        SMALLINT,      -- workAccident           (0/1)
    attrition_flag       SMALLINT,      -- left                   (0/1)
    promoted_last_5yrs   SMALLINT,      -- promotionInLast5years  (0/1)
    department           TEXT,          -- dept
    salary_band          TEXT           -- salary                 (low / medium / high)
);