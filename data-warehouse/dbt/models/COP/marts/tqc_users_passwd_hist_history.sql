-- source: stg_tqc_users_passwd_hist  pk: usrph_code
SELECT
  usrph_code,
  usrph_usr_code,
  usrph_usr_username,
  usr_pwd,
  usr_pwd_change_dt,
  usr_pwd_change_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrph_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_users_passwd_hist') }}
ORDER BY usrph_code, valid_from
