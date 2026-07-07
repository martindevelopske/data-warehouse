-- source: stg_gin_motor_body_types  pk: mbt_code
SELECT
  mbt_code,
  mbt_body_type,
  mbt_body_type_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mbt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_body_types') }}
ORDER BY mbt_code, valid_from
