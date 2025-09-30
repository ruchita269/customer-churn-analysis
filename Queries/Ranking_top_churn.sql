-- Example: area_code
SELECT area_code, COUNT(*) cnt, SUM(churn) churned, SAFE_DIVIDE(SUM(churn), COUNT(*)) churn_rate
FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`
GROUP BY area_code
ORDER BY churn_rate DESC;
