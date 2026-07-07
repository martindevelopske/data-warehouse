-- source: stg_xmlp_sched_job  pk: job_id
SELECT
  job_id,
  last_updated,
  created,
  bursting_parameters,
  delivery_parameters,
  schedule_parameters,
  report_parameters,
  locale,
  xschurl,
  delivery_description,
  schedule_description,
  end_date,
  start_date,
  bursting,
  shared_option,
  run_type,
  user_description,
  user_job_name,
  issuer,
  owner,
  report_url,
  job_group,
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
FROM {{ ref('stg_xmlp_sched_job') }}
ORDER BY job_id, valid_from
