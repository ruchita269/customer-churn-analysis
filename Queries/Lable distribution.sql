-- label distribution
SELECT
  churn,
  COUNT(*) AS cnt
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`
GROUP BY churn
ORDER BY cnt DESC;
