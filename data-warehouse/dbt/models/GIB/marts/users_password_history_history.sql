-- source: stg_users_password_history  pk: usrph_code
SELECT
  usrph_code,
  usrph_usr_id,
  usr_pwd,
  usr_pwd_change_dt,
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
FROM {{ ref('stg_users_password_history') }}
ORDER BY usrph_code, valid_from
