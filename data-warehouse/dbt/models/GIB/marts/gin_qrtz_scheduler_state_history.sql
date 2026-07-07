-- source: stg_gin_qrtz_scheduler_state  pk: sched_name
SELECT
  sched_name,
  instance_name,
  last_checkin_time,
  checkin_interval,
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
FROM {{ ref('stg_gin_qrtz_scheduler_state') }}
ORDER BY sched_name, valid_from
