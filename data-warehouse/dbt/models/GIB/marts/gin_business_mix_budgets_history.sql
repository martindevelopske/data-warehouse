-- source: stg_gin_business_mix_budgets  pk: bmb_code
SELECT
  bmb_code,
  bmb_motor_percentage,
  bmb_non_motor_percentage,
  bmb_motor_amount,
  bmb_non_motor_amount,
  bmb_brn_code,
  bmb_gby_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bmb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_business_mix_budgets') }}
ORDER BY bmb_code, valid_from
