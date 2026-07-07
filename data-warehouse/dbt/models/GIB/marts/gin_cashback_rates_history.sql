-- source: stg_gin_cashback_rates  pk: cashr_code
SELECT
  cashr_code,
  cashr_pro_code,
  cashr_level,
  cashr_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cashr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cashback_rates') }}
ORDER BY cashr_code, valid_from
