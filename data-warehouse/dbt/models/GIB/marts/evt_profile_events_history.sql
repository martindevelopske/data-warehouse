-- source: stg_evt_profile_events  pk: profile_id
SELECT
  profile_id,
  event_id,
  event_name,
  frequency,
  frequency_units,
  num_args,
  args,
  fixit_job_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY profile_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_profile_events') }}
ORDER BY profile_id, valid_from
