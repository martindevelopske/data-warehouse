-- source: stg_tqc_branch_departments  pk: bdep_code
SELECT
  bdep_code,
  bdep_brn_code,
  bdep_dep_code,
  bdep_dept_head,
  bdep_wef,
  bdep_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bdep_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_departments') }}
ORDER BY bdep_code, valid_from
