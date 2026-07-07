-- source: stg_act_hi_actinst  pk: id_
SELECT
  id_,
  parent_act_inst_id_,
  proc_def_key_,
  proc_def_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  execution_id_,
  act_id_,
  task_id_,
  call_proc_inst_id_,
  call_case_inst_id_,
  act_name_,
  act_type_,
  assignee_,
  start_time_,
  end_time_,
  duration_,
  act_inst_state_,
  sequence_counter_,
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
FROM {{ ref('stg_act_hi_actinst') }}
ORDER BY id_, valid_from
