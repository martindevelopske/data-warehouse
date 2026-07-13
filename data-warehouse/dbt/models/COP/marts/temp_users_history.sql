-- source: stg_temp_users  pk: usr_code
SELECT
  usr_code,
  usr_username,
  usr_name,
  usr_last_date,
  usr_dt_created,
  usr_status,
  usr_pwd,
  usr_created_by,
  usr_email,
  usr_per_rank_id,
  usr_per_rank_sht_desc,
  usr_per_id,
  usr_personel_rank,
  usr_pwd_changed,
  usr_pwd_reset,
  usr_login_attempts,
  usr_sign,
  usr_ref,
  usr_type,
  usr_signature,
  usr_acct_mgr,
  usr_pwd_reset_code,
  usr_cell_phone_no,
  usr_wef_dt,
  usr_wet_dt,
  usr_secq_code,
  usr_security_answer,
  usr_authorized,
  usr_authorized_by,
  usr_acc_code,
  usr_web_user,
  usr_sact_code,
  usr_agn_code,
  usr_pin,
  usr_updated_date,
  usr_updated_by,
  usr_cou_code,
  usr_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_users') }}
ORDER BY usr_code, valid_from
