-- source: stg_tqc_user_changed_logs  pk: usr_codel
SELECT
  usr_codel,
  usr_usernamel,
  usr_namel,
  usr_last_datel,
  usr_dt_createdl,
  usr_statusl,
  usr_pwdl,
  usr_created_byl,
  usr_emaill,
  usr_per_rank_idl,
  usr_per_rank_sht_descl,
  usr_per_idl,
  usr_personel_rankl,
  usr_pwd_changedl,
  usr_pwd_resetl,
  usr_login_attemptsl,
  usr_signl,
  usr_refl,
  usr_typel,
  usr_signaturel,
  usr_pwd_reset_codel,
  usr_acct_mgrl,
  usr_cell_phone_nol,
  usr_wef_dtl,
  usr_wet_dtl,
  usr_secq_codel,
  usr_security_answerl,
  usr_pw_wefl,
  usr_pw_wetl,
  usr_pw_wet_alertl,
  usr_sact_codel,
  usr_agn_codel,
  usr_authorized_byl,
  usr_authorizedl,
  usr_updated_byl,
  usr_updated_datel,
  usr_reset_byl,
  usr_pinl,
  usr_date_chngl,
  usr_change_typel,
  usr_posted_byl,
  usr_activated_onl,
  usr_deactivated_onl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usr_codel ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_changed_logs') }}
ORDER BY usr_codel, valid_from
