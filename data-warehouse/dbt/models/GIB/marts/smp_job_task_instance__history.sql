-- source: stg_smp_job_task_instance_  pk: id
SELECT
  id,
  owner,
  task_level,
  task_sequence,
  clsid,
  display_name,
  length,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smp_job_task_instance_') }}
ORDER BY id, valid_from
