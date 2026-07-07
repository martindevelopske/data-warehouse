-- source: stg_gin_boquet_options  pk: bo_code
SELECT
  bo_code,
  bo_sht_desc,
  bo_desc,
  bo_bind_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_boquet_options') }}
ORDER BY bo_code, valid_from
