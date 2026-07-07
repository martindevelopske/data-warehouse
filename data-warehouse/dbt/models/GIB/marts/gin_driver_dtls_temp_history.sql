-- source: stg_gin_driver_dtls_temp  pk: drt_code
SELECT
  drt_code,
  drt_name,
  drt_gender,
  drt_dob,
  drt_ddl,
  drt_rship,
  drt_pin,
  drt_id_no,
  drt_passport_no,
  drt_driving_license_no,
  drt_tel,
  drt_occupation,
  drt_driver_experience,
  drt_email_addrs,
  drt_sms_tel,
  drt_prp_code,
  drt_dr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY drt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_driver_dtls_temp') }}
ORDER BY drt_code, valid_from
