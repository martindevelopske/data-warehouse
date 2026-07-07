-- source: stg_tqc_user_system_roles_logs  pk: usrll_usr_code
SELECT
  usrll_usr_code,
  usrll_srl_code,
  usrll_grant_date,
  usrll_revoke_date,
  usrll_grant_by_usr_code,
  usrll_revoke_by_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrll_usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_system_roles_logs') }}
ORDER BY usrll_usr_code, valid_from
