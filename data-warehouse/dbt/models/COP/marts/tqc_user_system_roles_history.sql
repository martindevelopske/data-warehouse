-- source: stg_tqc_user_system_roles  pk: usrl_usr_code
SELECT
  usrl_usr_code,
  usrl_srl_code,
  usrl_grant_date,
  usrl_revoke_date,
  usrl_grant_by_usr_code,
  usrl_revoke_by_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrl_usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_system_roles') }}
ORDER BY usrl_usr_code, valid_from
