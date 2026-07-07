-- source: stg_tqc_employee_roles_assgn  pk: rosa_code
SELECT
  rosa_code,
  rosa_staff_id,
  rosa_srls_code,
  rosa_sys_code,
  rosa_done_by,
  rosa_done_date,
  rosa_auth_by,
  rosa_auth_date,
  rosa_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rosa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_employee_roles_assgn') }}
ORDER BY rosa_code, valid_from
