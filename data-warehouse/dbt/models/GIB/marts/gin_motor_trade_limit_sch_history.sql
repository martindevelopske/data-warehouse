-- source: stg_gin_motor_trade_limit_sch  pk: mtl_code
SELECT
  mtl_code,
  mtl_ipu_code,
  mtl_limit_desc,
  mtl_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_trade_limit_sch') }}
ORDER BY mtl_code, valid_from
