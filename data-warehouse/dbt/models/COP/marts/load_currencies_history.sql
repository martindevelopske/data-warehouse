-- source: stg_load_currencies  pk: currencysymbol
SELECT
  currencysymbol,
  currencyname,
  roundoff,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY currencysymbol ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_currencies') }}
ORDER BY currencysymbol, valid_from
