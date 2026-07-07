-- source: stg_mpesa_codes  pk: mpesa_codes
SELECT
  mpesa_codes,
  amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpesa_codes ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_mpesa_codes') }}
ORDER BY mpesa_codes, valid_from
