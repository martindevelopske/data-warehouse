-- source: stg_tqc_user_session_logins  pk: uss_code
SELECT
  uss_code,
  uss_user,
  uss_host_ip,
  uss_time_logged_in,
  uss_time_logged_out,
  uss_status,
  uss_sys_code,
  uss_browser,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_session_logins') }}
ORDER BY uss_code, valid_from
