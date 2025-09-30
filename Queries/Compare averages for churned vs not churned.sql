SELECT
  AVG(IF(churn=1, total_day_minutes, NULL)) AS avg_minutes_churned,
  AVG(IF(churn=0, total_day_minutes, NULL)) AS avg_minutes_not_churned,
  AVG(IF(churn=1, customer_service_calls, NULL)) AS avg_support_calls_churned,
  AVG(IF(churn=0, customer_service_calls, NULL)) AS avg_support_calls_not_churned
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;
