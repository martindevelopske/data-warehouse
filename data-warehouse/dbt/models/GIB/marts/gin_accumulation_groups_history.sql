-- source: stg_gin_accumulation_groups  pk: sza_code
SELECT
  sza_code,
  sza_sht_desc,
  sza_desc,
  sza_per_zone,
  sza_per_prod_scl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sza_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accumulation_groups') }}
ORDER BY sza_code, valid_from
