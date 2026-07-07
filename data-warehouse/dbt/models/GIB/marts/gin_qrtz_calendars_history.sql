-- source: stg_gin_qrtz_calendars  pk: sched_name
SELECT
  sched_name,
  calendar_name,
  calendar,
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
FROM {{ ref('stg_gin_qrtz_calendars') }}
ORDER BY sched_name, valid_from
