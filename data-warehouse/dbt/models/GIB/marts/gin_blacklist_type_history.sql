-- source: stg_gin_blacklist_type  pk: blt_code
SELECT
  blt_code,
  blt_sht_desc,
  blty_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY blt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_blacklist_type') }}
ORDER BY blt_code, valid_from
