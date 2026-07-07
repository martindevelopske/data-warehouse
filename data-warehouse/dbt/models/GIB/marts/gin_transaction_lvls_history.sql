-- source: stg_gin_transaction_lvls  pk: tl_lvl_code
SELECT
  tl_lvl_code,
  tl_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tl_lvl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_transaction_lvls') }}
ORDER BY tl_lvl_code, valid_from
