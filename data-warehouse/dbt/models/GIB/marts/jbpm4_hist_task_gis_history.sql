-- source: stg_jbpm4_hist_task_gis  pk: dbid_
SELECT
  dbid_,
  dbversion_,
  execution_,
  outcome_,
  assignee_,
  priority_,
  state_,
  create_,
  end_,
  duration_,
  nextidx_,
  supertask_,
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
FROM {{ ref('stg_jbpm4_hist_task_gis') }}
ORDER BY dbid_, valid_from
