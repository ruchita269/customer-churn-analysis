CREATE OR REPLACE MODEL `keen-bucksaw-472311-k6.Tele_Churn.tele_churn_model_v3`
OPTIONS(
  model_type = 'logistic_reg',
  input_label_cols = ['churn']
) AS
SELECT
  -- label: normalize churn to 0/1 whether it's 'Yes'/'No', 'TRUE'/'FALSE', '1'/'0', or numeric
  CASE
    WHEN SAFE_CAST(churn AS INT64) = 1 THEN 1
    WHEN LOWER(CAST(churn AS STRING)) IN ('1','true','yes','y') THEN 1
    ELSE 0
  END AS churn,

  SAFE_CAST(account_length AS INT64) AS account_length,

  -- use the column names you have in your table (plural form)
  SAFE_CAST(international_plans_flag AS INT64) AS international_plan_flag,
  SAFE_CAST(voice_mail_plans_flag   AS INT64) AS voice_mail_plan_flag,

  SAFE_CAST(number_vmail_messages AS INT64) AS number_vmail_messages,

  SAFE_CAST(total_day_minutes  AS FLOAT64) AS total_day_minutes,
  SAFE_CAST(total_day_calls    AS INT64)   AS total_day_calls,
  SAFE_CAST(total_eve_minutes  AS FLOAT64) AS total_eve_minutes,
  SAFE_CAST(total_night_minutes AS FLOAT64) AS total_night_minutes,
  SAFE_CAST(total_intl_minutes AS FLOAT64) AS total_intl_minutes,

  SAFE_CAST(customer_service_calls AS INT64) AS customer_service_calls

FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;
