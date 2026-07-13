-- source: stg_qrtz_triggers  pk: qt_code
SELECT
  qt_code,
  qt_job_name,
  qt_description,
  qt_next_fire_time,
  qt_prev_fire_time,
  qt_start_time,
  qt_end_time,
  qt_sys_code,
  qt_recurrence,
  qt_recurrence_type,
  qt_job_assignee,
  qt_notified_fail_user,
  qt_notified_succ_user,
  qt_reccurence_interval,
  qt_job_type,
  qt_job_template,
  qt_fail_notify_template,
  qt_succ_notify_template,
  qt_cron_expression,
  qt_status,
  qt_threshold_value,
  qt_threshold_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_qrtz_triggers') }}
ORDER BY qt_code, valid_from
