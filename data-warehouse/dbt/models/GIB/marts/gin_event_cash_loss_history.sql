-- source: stg_gin_event_cash_loss  pk: ecashl_code
SELECT
  ecashl_code,
  ecashl_eve_code,
  ecashl_event_date,
  ecashl_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ecashl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_event_cash_loss') }}
ORDER BY ecashl_code, valid_from
