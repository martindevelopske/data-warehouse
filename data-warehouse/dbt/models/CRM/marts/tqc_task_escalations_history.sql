-- source: stg_tqc_task_escalations  pk: tte_task_id
SELECT
  tte_task_id,
  tte_jpdl_name,
  tte_activity_name,
  tte_level,
  tte_assignee,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tte_task_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_task_escalations') }}
ORDER BY tte_task_id, valid_from
