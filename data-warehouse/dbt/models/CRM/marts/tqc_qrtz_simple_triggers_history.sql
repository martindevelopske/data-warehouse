-- source: stg_tqc_qrtz_simple_triggers  pk: sched_name
SELECT
  sched_name,
  trigger_name,
  trigger_group,
  repeat_count,
  repeat_interval,
  times_triggered,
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
FROM {{ ref('stg_tqc_qrtz_simple_triggers') }}
ORDER BY sched_name, valid_from
