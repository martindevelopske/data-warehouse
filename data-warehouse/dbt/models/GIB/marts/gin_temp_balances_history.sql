-- source: stg_gin_temp_balances  pk: brn_code
SELECT
  brn_code,
  acc_num,
  name,
  thirty_days,
  sixty_days,
  ninety_days,
  over_ninety_days,
  total,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_balances') }}
ORDER BY brn_code, valid_from
