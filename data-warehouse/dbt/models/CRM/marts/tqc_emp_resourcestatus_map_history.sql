-- source: stg_tqc_emp_resourcestatus_map  pk: resm_code
SELECT
  resm_code,
  resm_res_code,
  resm_rest_code,
  resm_rest_desc,
  resm_done_by,
  resm_done_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY resm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_emp_resourcestatus_map') }}
ORDER BY resm_code, valid_from
