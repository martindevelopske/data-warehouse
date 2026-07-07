-- source: stg_gin_motor_craft  pk: plcft_code
SELECT
  plcft_code,
  plcft_ipu_code,
  plcft_body_type,
  plcft_hull,
  plcft_speed,
  plcft_motor,
  plcft_value,
  plcft_outer_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plcft_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_craft') }}
ORDER BY plcft_code, valid_from
