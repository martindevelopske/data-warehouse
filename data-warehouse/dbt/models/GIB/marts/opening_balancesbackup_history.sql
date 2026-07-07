-- source: stg_opening_balancesbackup  pk: account_no
SELECT
  account_no,
  account_name,
  dr,
  cr,
  type,
  org_code,
  acc_year,
  balance,
  account_period,
  acc_brh,
  acc_div_code,
  opb_sys_manual,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY account_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_opening_balancesbackup') }}
ORDER BY account_no, valid_from
