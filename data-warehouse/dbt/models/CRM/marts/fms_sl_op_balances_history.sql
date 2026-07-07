-- source: stg_fms_sl_op_balances  pk: sob_code
SELECT
  sob_code,
  sob_sla_code,
  sob_year,
  sob_period,
  sob_op_bal,
  sob_as_at,
  sob_org_code,
  sob_sys_manual,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sob_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_sl_op_balances') }}
ORDER BY sob_code, valid_from
