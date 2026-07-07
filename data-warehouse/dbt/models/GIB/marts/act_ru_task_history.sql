-- source: stg_act_ru_task  pk: id_
SELECT
  id_,
  rev_,
  execution_id_,
  proc_inst_id_,
  proc_def_id_,
  case_execution_id_,
  case_inst_id_,
  case_def_id_,
  name_,
  parent_task_id_,
  description_,
  task_def_key_,
  owner_,
  assignee_,
  delegation_,
  priority_,
  create_time_,
  last_updated_,
  due_date_,
  follow_up_date_,
  suspension_state_,
  tenant_id_,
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
FROM {{ ref('stg_act_ru_task') }}
ORDER BY id_, valid_from
