-- source: stg_gin_motor_cycle_sch  pk: mcs_code
SELECT
  mcs_code,
  mcs_ipu_code,
  mcs_reg_no,
  mcs_make,
  mcs_cubic_capacity,
  mcs_yr_manft,
  mcs_carry_capacity,
  mcs_value,
  mcs_body_type,
  mcs_covt_code,
  mcs_covt_sht_desc,
  mcs_itemno,
  mcs_frame_no,
  mcs_engine_no,
  mcs_qr_code,
  mcs_qsr_code,
  mcs_color,
  mcs_terrorism_applicable,
  mcs_regular_driver_name,
  mcs_driver_licence_date,
  mcs_licence_no,
  mcs_driver_relation_insured,
  mcs_driver_email_address,
  mcs_executive_driver,
  mcs_driver_sms_no,
  mcs_cc_loading,
  mcs_cert_type,
  mcs_model,
  mcs_age_loading,
  mcs_yr_reg,
  mcs_acc_limit,
  mcs_body_id,
  mcs_cmb_claim_no,
  mcs_color_id,
  mcs_colour,
  mcs_condition,
  mcs_itmno_code,
  mcs_logbook,
  mcs_logbook_no,
  mcs_make_id,
  mcs_motive_power,
  mcs_tonnage,
  mcs_fuel_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_cycle_sch') }}
ORDER BY mcs_code, valid_from
