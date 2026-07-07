-- source: stg_gin_web_motor_sch  pk: mps_ipu_code
SELECT
  mps_ipu_code,
  mps_reg_no,
  mps_make,
  mps_cubic_capacity,
  mps_yr_manft,
  mps_carry_capacity,
  mps_value,
  mps_body_type,
  mps_cover_type,
  mps_itemno,
  mps_chasis_no,
  mps_engine_no,
  mps_color,
  mps_logbook,
  mps_acc_limit,
  mps_itmno_code,
  mps_waiver_1st_amt,
  mps_car_hire,
  mps_covt_code,
  mps_add_edit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mps_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_motor_sch') }}
ORDER BY mps_ipu_code, valid_from
