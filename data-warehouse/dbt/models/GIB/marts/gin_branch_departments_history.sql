-- source: stg_gin_branch_departments  pk: bd_brn_code
SELECT
  bd_brn_code,
  bd_dept_code,
  bd_head,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bd_brn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_branch_departments') }}
ORDER BY bd_brn_code, valid_from
