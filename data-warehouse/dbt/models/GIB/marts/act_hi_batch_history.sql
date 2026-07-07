-- source: stg_act_hi_batch  pk: id_
SELECT
  id_,
  type_,
  total_jobs_,
  jobs_per_seed_,
  invocations_per_job_,
  seed_job_def_id_,
  monitor_job_def_id_,
  batch_job_def_id_,
  tenant_id_,
  create_user_id_,
  start_time_,
  end_time_,
  removal_time_,
  exec_start_time_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_act_hi_batch') }}
ORDER BY id_, valid_from
