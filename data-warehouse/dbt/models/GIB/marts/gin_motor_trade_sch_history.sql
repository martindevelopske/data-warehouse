-- source: stg_gin_motor_trade_sch  pk: mts_code
SELECT
  mts_code,
  mts_ipu_code,
  mts_vehicle_covered,
  mts_reg_no,
  mts_make,
  mts_cubic_capacity,
  mts_value,
  mts_body_type,
  mts_cover_type,
  mts_itemno,
  mts_color,
  mts_qr_code,
  mts_qsr_code,
  mts_acc_limit,
  mts_carry_capacity,
  mts_yr_manft,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_trade_sch') }}
ORDER BY mts_code, valid_from
