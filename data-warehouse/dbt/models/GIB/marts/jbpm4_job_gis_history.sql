-- source: stg_jbpm4_job_gis  pk: dbid_
SELECT
  dbid_,
  class_,
  dbversion_,
  duedate_,
  state_,
  isexclusive_,
  lockowner_,
  lockexptime_,
  exception_,
  retries_,
  processinstance_,
  execution_,
  cfg_,
  signal_,
  event_,
  repeat_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dbid_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_jbpm4_job_gis') }}
ORDER BY dbid_, valid_from
