-- source: stg_gin_driver_dtls  pk: dr_code
SELECT
  dr_code,
  dr_name,
  dr_gender,
  dr_dob,
  dr_ddl,
  dr_rship,
  dr_pin,
  dr_id_no,
  dr_passport_no,
  dr_driving_license_no,
  dr_tel,
  dr_occupation,
  dr_driver_experience,
  dr_email_addrs,
  dr_sms_tel,
  dr_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_driver_dtls') }}
ORDER BY dr_code, valid_from
