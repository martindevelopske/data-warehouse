-- source: stg_tqc_employee_resource_assgn  pk: resa_code
SELECT
  resa_code,
  resa_res_code,
  resa_staff_id,
  resa_remarks,
  resa_action,
  resa_done_by,
  resa_done_date,
  resa_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY resa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_employee_resource_assgn') }}
ORDER BY resa_code, valid_from
