-- source: stg_gin_qrtz_job_details  pk: sched_name
SELECT
  sched_name,
  job_name,
  job_group,
  description,
  job_class_name,
  is_durable,
  is_nonconcurrent,
  is_update_data,
  requests_recovery,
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
FROM {{ ref('stg_gin_qrtz_job_details') }}
ORDER BY sched_name, valid_from
