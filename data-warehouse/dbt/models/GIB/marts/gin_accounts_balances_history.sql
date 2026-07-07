-- source: stg_gin_accounts_balances  pk: abl_code
SELECT
  abl_code,
  abl_act_code,
  abl_balance,
  abl_execution_time,
  abl_brn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY abl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accounts_balances') }}
ORDER BY abl_code, valid_from
