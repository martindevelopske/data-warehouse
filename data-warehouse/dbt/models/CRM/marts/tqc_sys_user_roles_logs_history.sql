-- source: stg_tqc_sys_user_roles_logs  pk: usrr_usr_codel
SELECT
  usrr_usr_codel,
  usrr_srls_codel,
  usrr_grant_datel,
  usrr_revoke_datel,
  usrr_grant_by_usr_codel,
  usrr_revoke_by_usr_codel,
  usrr_change_typel,
  usrr_change_datel,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrr_usr_codel ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_user_roles_logs') }}
ORDER BY usrr_usr_codel, valid_from
