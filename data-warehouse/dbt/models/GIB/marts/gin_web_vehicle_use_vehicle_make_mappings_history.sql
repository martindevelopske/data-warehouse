-- source: stg_gin_web_vehicle_use_vehicle_make_mappings  pk: vehicle_use_scl_code
SELECT
  vehicle_use_scl_code,
  vehicle_make_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vehicle_use_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_vehicle_use_vehicle_make_mappings') }}
ORDER BY vehicle_use_scl_code, valid_from
