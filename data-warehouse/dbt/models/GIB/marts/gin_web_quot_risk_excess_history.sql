-- source: stg_gin_web_quot_risk_excess  pk: wqre_code
SELECT
  wqre_code,
  wqre_excesses,
  wqre_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wqre_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_quot_risk_excess') }}
ORDER BY wqre_code, valid_from
