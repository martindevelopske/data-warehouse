-- source: stg_tqc_web_admins  pk: wadm_code
SELECT
  wadm_code,
  wadm_name,
  wadm_other_names,
  wadm_dob,
  wadm_tel,
  wadm_email_addr,
  wadm_sms_tel,
  wadm_username,
  wadm_login_allowed,
  wadm_pwd_changed,
  wadm_pwd_reset,
  wadm_date_created,
  wadm_status,
  wadm_login_attempts,
  wadm_personel_rank,
  wadm_last_login_date,
  wadm_reset_code,
  wadm_web_pwd,
  wadm_reset_expires_at,
  wadm_usr_code,
  wadm_token_expires_at,
  wadm_token,
  wadm_pwd_reset_allowed,
  wadm_super_user,
  wadm_pwd_reset_id,
  wadm_send_activation_link,
  wadm_account_expires_on,
  wadm_password_expires_on,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wadm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_admins') }}
ORDER BY wadm_code, valid_from
