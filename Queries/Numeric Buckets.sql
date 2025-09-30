WITH with_q AS (
  SELECT
    *,
    NTILE(4) OVER (ORDER BY total_day_minutes) AS total_minutes_quartile
  FROM `keen-bucksaw-472311-k6.Tele_Churn.Tele_churn_data`
)
SELECT
  total_minutes_quartile,
  COUNT(*) AS cnt,
  MIN(total_day_minutes) AS min_total_minutes,
  MAX(total_day_minutes) AS max_total_minutes,
  SAFE_DIVIDE(SUM(churn), COUNT(*)) AS churn_rate
FROM with_q
GROUP BY total_minutes_quartile
ORDER BY total_minutes_quartile;
