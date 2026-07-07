-- source: stg_leave_balance_tbl  pk: payroll_no
SELECT
  payroll_no,
  staff,
  opening_balances,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY payroll_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_leave_balance_tbl') }}
ORDER BY payroll_no, valid_from
