---cleaned check---

-- 3.1 quick schema + sample
SELECT * FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data` LIMIT 10;

-- 3.2 row counts and churn rate
SELECT
  COUNT(*) AS total_rows,
  SUM(churn) AS churned_customers,
  SAFE_DIVIDE(SUM(churn), COUNT(*)) AS churn_rate
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`;

-- 3.3 check plan flags distribution
SELECT
  international_plan_flag,
  COUNT(*) AS cnt,
  SUM(churn) AS churned,
  SAFE_DIVIDE(SUM(churn), COUNT(*)) AS churn_rate
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`
GROUP BY international_plan_flag
ORDER BY international_plan_flag;

