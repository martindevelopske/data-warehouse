-- source: stg_tqc_sys_group_users  pk: gsusr_code
SELECT
  gsusr_code,
  gsusr_sys_code,
  gsusr_grp_usr_code,
  gsusr_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsusr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_group_users') }}
ORDER BY gsusr_code, valid_from
