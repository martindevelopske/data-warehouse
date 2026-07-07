-- source: stg_gin_web_motor_private_sch  pk: mps_code
SELECT
  mps_code,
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
  mps_car_hire,
  mps_waiver_1st_amt,
  mps_chasis_no,
  mps_engine_no,
  mps_colour,
  mps_logbook_no,
  mps_color,
  mps_logbook,
  mps_acc_limit,
  mps_itmno_code,
  mps_qr_code,
  mps_qsr_code,
  mps_cmb_claim_no,
  mps_body_id,
  mps_make_id,
  mps_condition,
  mps_color_id,
  mps_motive_power,
  mpo_member_no,
  mps_terrorism_applicable,
  mps_accesories,
  mps_securitydevice1,
  mps_securitydevice2,
  mps_model,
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
FROM {{ ref('stg_gin_web_motor_private_sch') }}
ORDER BY mps_code, valid_from
