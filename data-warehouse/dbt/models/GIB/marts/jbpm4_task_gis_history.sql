-- source: stg_jbpm4_task_gis  pk: dbid_
SELECT
  dbid_,
  class_,
  dbversion_,
  name_,
  descr_,
  state_,
  susphiststate_,
  assignee_,
  form_,
  priority_,
  create_,
  duedate_,
  progress_,
  signalling_,
  execution_id_,
  activity_name_,
  hasvars_,
  supertask_,
  execution_,
  procinst_,
  swimlane_,
  taskdefname_,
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
FROM {{ ref('stg_jbpm4_task_gis') }}
ORDER BY dbid_, valid_from
