-- source: stg_tqc_activity_tasks  pk: at_code
SELECT
  at_code,
  at_act_code,
  at_date_from,
  at_date_to,
  at_subject,
  at_status_id,
  at_priority_code,
  at_acc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY at_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_activity_tasks') }}
ORDER BY at_code, valid_from
