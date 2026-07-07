-- source: stg_qrtz_fired_triggers  pk: sched_name
SELECT
  sched_name,
  entry_id,
  trigger_name,
  trigger_group,
  instance_name,
  fired_time,
  sched_time,
  priority,
  state,
  job_name,
  job_group,
  is_nonconcurrent,
  requests_recovery,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sched_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qrtz_fired_triggers') }}
ORDER BY sched_name, valid_from
