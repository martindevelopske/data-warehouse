-- source: stg_act_hi_taskinst  pk: id_
SELECT
  id_,
  task_def_key_,
  proc_def_key_,
  proc_def_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  execution_id_,
  case_def_key_,
  case_def_id_,
  case_inst_id_,
  case_execution_id_,
  act_inst_id_,
  parent_task_id_,
  name_,
  description_,
  owner_,
  assignee_,
  start_time_,
  end_time_,
  duration_,
  delete_reason_,
  priority_,
  due_date_,
  follow_up_date_,
  tenant_id_,
  removal_time_,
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
FROM {{ ref('stg_act_hi_taskinst') }}
ORDER BY id_, valid_from
