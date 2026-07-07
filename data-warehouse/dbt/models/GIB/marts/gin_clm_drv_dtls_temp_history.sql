-- source: stg_gin_clm_drv_dtls_temp  pk: cdrt_code
SELECT
  cdrt_code,
  cdrt_name,
  cdrt_gender,
  cdrt_dob,
  cdrt_ddl,
  cdrt_cmb_claim_no,
  cdrt_cmb_pol_batch_no,
  cdrt_rship,
  cdrt_ipu_code,
  cdrt_pin,
  cdrt_id_no,
  cdrt_passport_no,
  cdrt_driving_license_no,
  cdrt_tel,
  cdrt_occupation,
  cdrt_driver_experience,
  cdrt_third_party_self,
  cdrt_clmp_code,
  cdrt_module,
  cdrt_insured_driver,
  cdrt_drt_code,
  cdrt_email_addrs,
  cdrt_sms_tel,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdrt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_drv_dtls_temp') }}
ORDER BY cdrt_code, valid_from
