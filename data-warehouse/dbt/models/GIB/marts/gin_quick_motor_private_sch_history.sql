-- source: stg_gin_quick_motor_private_sch  pk: mps_code
SELECT
  mps_code,
  mps_qqtn_code_code,
  mps_reg_no,
  mps_make,
  mps_cubic_capacity,
  mps_yr_manft,
  mps_carry_capacity,
  mps_value,
  mps_body_type,
  mps_itemno,
  mps_chasis_no,
  mps_engine_no,
  mps_colour,
  mps_logbook_no,
  mps_color,
  mps_logbook,
  mps_acc_limit,
  mps_itmno_code,
  mps_body_id,
  mps_make_id,
  mps_color_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quick_motor_private_sch') }}
ORDER BY mps_code, valid_from
