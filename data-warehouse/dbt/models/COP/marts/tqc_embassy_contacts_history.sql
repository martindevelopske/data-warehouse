-- source: stg_tqc_embassy_contacts  pk: accc_code
SELECT
  accc_code,
  accc_cou_code,
  accc_name,
  accc_other_names,
  accc_dob,
  accc_tel,
  accc_email_addr,
  accc_sms_tel,
  accc_username,
  accc_pwd,
  accc_login_allowed,
  accc_pwd_changed,
  accc_pwd_reset,
  accc_dt_created,
  accc_status,
  accc_login_attempts,
  accc_personel_rank,
  accc_last_login_date,
  accc_created_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_embassy_contacts') }}
ORDER BY accc_code, valid_from
