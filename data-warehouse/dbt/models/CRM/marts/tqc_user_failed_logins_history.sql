-- source: stg_tqc_user_failed_logins  pk: ufl_code
SELECT
  ufl_code,
  ufl_username,
  ufl_branch,
  ufl_system_code,
  ufl_host,
  ufl_login_time,
  ufl_from,
  ufl_account_status,
  ufl_usr_code,
  ufl_ip,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ufl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_failed_logins') }}
ORDER BY ufl_code, valid_from
