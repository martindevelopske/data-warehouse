-- source: stg_gin_motor_sec_device_types  pk: msdt_code
SELECT
  msdt_code,
  msdt_type,
  msdt_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY msdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_sec_device_types') }}
ORDER BY msdt_code, valid_from
