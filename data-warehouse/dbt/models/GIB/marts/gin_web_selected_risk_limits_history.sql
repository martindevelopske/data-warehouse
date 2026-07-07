-- source: stg_gin_web_selected_risk_limits  pk: limit_code
SELECT
  limit_code,
  limit_amnt,
  sect_code,
  qr_code,
  bind_code,
  quot_code,
  limit_deleted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY limit_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_selected_risk_limits') }}
ORDER BY limit_code, valid_from
