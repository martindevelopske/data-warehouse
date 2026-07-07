-- source: stg_gin_single_cash_loss  pk: scashl_code
SELECT
  scashl_code,
  scashl_cmb_claim_no,
  scashl_claim_date,
  scashl_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scashl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_single_cash_loss') }}
ORDER BY scashl_code, valid_from
