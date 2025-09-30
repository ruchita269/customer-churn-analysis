--- overall churnrate
SELECT
  COUNT(*) AS total_customers,
  SUM(churn) AS churned_customers,
  SAFE_DIVIDE(SUM(churn), COUNT(*)) AS churn_rate
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;
