-- source: stg_gin_pool_treaty_arrangements  pk: pta_code
SELECT
  pta_code,
  pta_sht_desc,
  pta_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pta_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pool_treaty_arrangements') }}
ORDER BY pta_code, valid_from
