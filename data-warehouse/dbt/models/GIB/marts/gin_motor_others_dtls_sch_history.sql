-- source: stg_gin_motor_others_dtls_sch  pk: mpo_code
SELECT
  mpo_code,
  mpo_ipu_pol_batch_no,
  mpo_limitations_use,
  mpo_geographical_limits,
  mpo_authorised_driver,
  mpo_garage_capacity,
  mpo_ipu_code,
  mpo_screen_code,
  mpo_deductible_desc,
  mpo_clauses_appl,
  mpo_member,
  mpo_member_no,
  mpo_qr_code,
  mpo_qsr_code,
  mpo_part_type,
  mpo_part_sno,
  mpo_part_value,
  mpo_vehicle_cond,
  mpo_vehicle_use,
  mpo_driver_dtls,
  mpo_other_driver_dtls,
  mpo_ncd_cert_no,
  mpo_prev_ins_name,
  mpo_decl_rmks,
  mpo_decl_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_others_dtls_sch') }}
ORDER BY mpo_code, valid_from
