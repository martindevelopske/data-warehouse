-- source: stg_tqc_web_login_details  pk: ld_code
SELECT
  ld_code,
  ld_sys_name,
  ld_sys_user_branch,
  ld_usr_type,
  ld_usr_username,
  ld_usr_login_dt,
  ld_usr_logout_dt,
  ld_host_ip,
  ld_browser,
  ld_os,
  ld_status,
  ld_login_type,
  ld_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ld_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_login_details') }}
ORDER BY ld_code, valid_from
