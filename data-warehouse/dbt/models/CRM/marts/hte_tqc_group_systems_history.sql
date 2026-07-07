-- source: stg_hte_tqc_group_systems  pk: rn_
SELECT
  rn_,
  created_date,
  grpsys_code,
  grpsys_org_grp_code,
  grpsys_sys_code,
  grpsys_wef,
  grpsys_wet,
  modified_date,
  created_by,
  grpsys_status,
  modified_by,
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
FROM {{ ref('stg_hte_tqc_group_systems') }}
ORDER BY rn_, valid_from
