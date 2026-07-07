-- source: stg_gin_issues_track  pk: ist_code
SELECT
  ist_code,
  ist_dept,
  ist_date,
  ist_caller,
  ist_ref_no,
  ist_ref_type,
  ist_task,
  ist_problem_desc,
  ist_implications,
  ist_status,
  ist_status_dt,
  ist_sol_category,
  ist_sol_remarks,
  ist_sol_by,
  ist_sol_date,
  ist_feedback_dt,
  ist_caller_satisfaction,
  ist_status_by,
  ist_prod_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ist_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_issues_track') }}
ORDER BY ist_code, valid_from
