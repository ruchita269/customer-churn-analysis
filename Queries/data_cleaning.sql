
-- -- 1.1 row count
-- SELECT COUNT(*) AS row FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;

-- -- 1.2 preview 10 rows to inspect column names (you'll likely see spaces in column names)
-- SELECT * FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data` LIMIT 10;
---cleanig data

CREATE OR REPLACE TABLE `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data` AS
SELECT
  state,
  SAFE_CAST(account_length AS INT64) AS account_length,
  SAFE_CAST(area_code AS INT64) AS area_code,

  -- handle BOOL or STRING by casting to STRING first
  CASE
    WHEN LOWER(CAST(international_plan AS STRING)) IN ('yes','y','true','1') THEN 1
    ELSE 0
  END AS international_plan_flag,

  CASE
    WHEN LOWER(CAST(voice_mail_plan AS STRING)) IN ('yes','y','true','1') THEN 1
    ELSE 0
  END AS voice_mail_plan_flag,

  SAFE_CAST(number_vmail_messages AS INT64) AS number_vmail_messages,
  SAFE_CAST(total_day_minutes AS FLOAT64) AS total_day_minutes,
  SAFE_CAST(total_day_calls AS INT64) AS total_day_calls,
  SAFE_CAST(total_day_charge AS FLOAT64) AS total_day_charge,
  SAFE_CAST(total_eve_minutes AS FLOAT64) AS total_eve_minutes,
  SAFE_CAST(total_eve_calls AS INT64) AS total_eve_calls,
  SAFE_CAST(total_eve_charge AS FLOAT64) AS total_eve_charge,
  SAFE_CAST(total_night_minutes AS FLOAT64) AS total_night_minutes,
  SAFE_CAST(total_night_calls AS INT64) AS total_night_calls,
  SAFE_CAST(total_night_charge AS FLOAT64) AS total_night_charge,
  SAFE_CAST(total_intl_minutes AS FLOAT64) AS total_intl_minutes,
  SAFE_CAST(total_intl_calls AS INT64) AS total_intl_calls,
  SAFE_CAST(total_intl_charge AS FLOAT64) AS total_intl_charge,
  SAFE_CAST(customer_service_calls AS INT64) AS customer_service_calls,

  -- churn: handle BOOL/STRING similarly and produce 0/1
  CASE
    WHEN LOWER(CAST(churn AS STRING)) IN ('yes','y','true','1') THEN 1
    ELSE 0
  END AS churn

FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;

