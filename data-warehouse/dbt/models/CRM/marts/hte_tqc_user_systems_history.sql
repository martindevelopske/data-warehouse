-- source: stg_hte_tqc_user_systems  pk: rn_
SELECT
  rn_,
  usys_code,
  usys_created_date,
  usys_modified_date,
  usys_org_code,
  usys_org_grp_code,
  usys_sys_code,
  usys_usr_code,
  usys_wef,
  usys_wet,
  usys_created_by,
  usys_modified_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_user_systems') }}
ORDER BY rn_, valid_from
