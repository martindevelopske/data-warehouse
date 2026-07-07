-- source: stg_qrtz_scheduler_job_info  pk: job_id
SELECT
  job_id,
  job_name,
  job_group,
  job_status,
  job_class,
  cron_expression,
  job_description,
  job_interface_name,
  job_repeat_time,
  job_cron_job,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY job_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qrtz_scheduler_job_info') }}
ORDER BY job_id, valid_from
