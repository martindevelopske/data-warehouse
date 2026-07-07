-- source: stg_tqc_user_brn_audit_logs  pk: ubal_code
SELECT
  ubal_code,
  ubal_usr_username,
  ubal_usr_branch,
  ubal_changed_by,
  ubal_action,
  ubal_changed_on,
  ubal_usr_brn_code,
  ubal_usr_usercode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ubal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_brn_audit_logs') }}
ORDER BY ubal_code, valid_from
