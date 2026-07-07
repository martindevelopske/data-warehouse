-- source: stg_gin_debtors  pk: old_account_code
SELECT
  old_account_code,
  thirty_days,
  sixty_days,
  ninty_days,
  over_ninty_days,
  balance,
  new_account_code,
  currentamt,
  agnname,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY old_account_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_debtors') }}
ORDER BY old_account_code, valid_from
