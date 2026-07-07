-- source: stg_debtordetails  pk: branch
SELECT
  branch,
  drcr_no,
  trans_date,
  account_no,
  intermediary,
  policy_no,
  insured,
  gross_prem,
  net_premium,
  settlement,
  grossbalance,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY branch ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_debtordetails') }}
ORDER BY branch, valid_from
