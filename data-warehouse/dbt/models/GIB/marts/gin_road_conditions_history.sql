-- source: stg_gin_road_conditions  pk: rdc_code
SELECT
  rdc_code,
  rdc_sht_desc,
  rdc_descn,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_road_conditions') }}
ORDER BY rdc_code, valid_from
