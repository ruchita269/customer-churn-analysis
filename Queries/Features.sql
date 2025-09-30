CREATE OR REPLACE TABLE `your_project.your_dataset.churn_features` AS
SELECT
  *,
  (IFNULL(total_day_minutes,0) + IFNULL(total_eve_minutes,0) + IFNULL(total_night_minutes,0) + IFNULL(total_intl_minutes,0)) AS total_minutes,
  (IFNULL(total_day_calls,0) + IFNULL(total_eve_calls,0) + IFNULL(total_night_calls,0) + IFNULL(total_intl_calls,0)) AS total_calls,
  (IFNULL(total_day_charge,0) + IFNULL(total_eve_charge,0) + IFNULL(total_night_charge,0) + IFNULL(total_intl_charge,0)) AS total_charges,
  SAFE_DIVIDE(total_day_minutes, NULLIF(total_day_calls,0)) AS avg_day_minutes_per_call
FROM `your_project.your_dataset.churn_cleaned`;
