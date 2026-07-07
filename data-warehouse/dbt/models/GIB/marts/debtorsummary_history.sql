-- source: stg_debtorsummary  pk: account_no
SELECT
  account_no,
  net_premium,
  settlement,
  grossbalance,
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
FROM {{ ref('stg_debtorsummary') }}
ORDER BY account_no, valid_from
