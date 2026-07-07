-- source: stg_gin_clm_drv_dtls  pk: cdr_code
SELECT
  cdr_code,
  cdr_name,
  cdr_gender,
  cdr_dob,
  cdr_ddl,
  cdr_cmb_claim_no,
  cdr_cmb_pol_batch_no,
  cdr_rship,
  cdr_ipu_code,
  cdr_pin,
  cdr_id_no,
  cdr_passport_no,
  cdr_driving_license_no,
  cdr_tel,
  cdr_occupation,
  cdr_driver_experience,
  cdr_third_party_self,
  cdr_clmp_code,
  cdr_email_addrs,
  cdr_sms_tel,
  cdr_dr_code,
  cdr_module,
  cdr_insured_driver,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_drv_dtls') }}
ORDER BY cdr_code, valid_from
