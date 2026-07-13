-- source: stg_tqc_user_web_system_auth_roles  pk: usar_usr_code
SELECT
  usar_usr_code,
  usar_sar_code,
  usar_grant_date,
  usar_revoke_date,
  usar_grant_by_usr_code,
  usar_revoke_by_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usar_usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_web_system_auth_roles') }}
ORDER BY usar_usr_code, valid_from
