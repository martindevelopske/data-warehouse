-- source: stg_tqc_user_logon  pk: usl_session_code
SELECT
  usl_session_code,
  usl_usr_code,
  usl_sys_code,
  usl_logon_dt,
  usl_logout_dt,
  usl_log_out_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usl_session_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_logon') }}
ORDER BY usl_session_code, valid_from
