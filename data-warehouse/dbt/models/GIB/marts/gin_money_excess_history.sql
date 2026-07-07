-- source: stg_gin_money_excess  pk: mone_code
SELECT
  mone_code,
  mone_ipu_code,
  mone_excess_amt,
  mone_excess_minimum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mone_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_money_excess') }}
ORDER BY mone_code, valid_from
