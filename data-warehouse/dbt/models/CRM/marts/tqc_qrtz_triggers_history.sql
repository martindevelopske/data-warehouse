-- source: stg_tqc_qrtz_triggers  pk: sched_name
SELECT
  sched_name,
  trigger_name,
  trigger_group,
  job_name,
  job_group,
  description,
  next_fire_time,
  prev_fire_time,
  priority,
  trigger_state,
  trigger_type,
  start_time,
  end_time,
  calendar_name,
  misfire_instr,
  job_data,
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
FROM {{ ref('stg_tqc_qrtz_triggers') }}
ORDER BY sched_name, valid_from
