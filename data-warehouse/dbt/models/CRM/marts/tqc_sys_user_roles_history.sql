-- source: stg_tqc_sys_user_roles  pk: usrr_usr_code
SELECT
  usrr_usr_code,
  usrr_srls_code,
  usrr_grant_date,
  usrr_revoke_date,
  usrr_grant_by_usr_code,
  usrr_revoke_by_usr_code,
  usrr_revoke_by_usr_name,
  usrr_created_by,
  usrr_created_date,
  usrr_modified_by,
  usrr_modified_date,
  usrr_revoke_test,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrr_usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_user_roles') }}
ORDER BY usrr_usr_code, valid_from
