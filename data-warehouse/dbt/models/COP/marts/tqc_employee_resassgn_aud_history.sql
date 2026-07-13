-- source: stg_tqc_employee_resassgn_aud  pk: resad_code
SELECT
  resad_code,
  resad_resa_code,
  resad_res_code,
  resad_staff_id,
  resad_remarks,
  resad_status,
  resad_done_by,
  resad_done_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY resad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_employee_resassgn_aud') }}
ORDER BY resad_code, valid_from
