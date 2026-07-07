-- source: stg_act_hi_op_log  pk: id_
SELECT
  id_,
  deployment_id_,
  proc_def_id_,
  proc_def_key_,
  root_proc_inst_id_,
  proc_inst_id_,
  execution_id_,
  case_def_id_,
  case_inst_id_,
  case_execution_id_,
  task_id_,
  job_id_,
  job_def_id_,
  batch_id_,
  user_id_,
  timestamp_,
  operation_type_,
  operation_id_,
  entity_type_,
  property_,
  org_value_,
  new_value_,
  tenant_id_,
  removal_time_,
  category_,
  external_task_id_,
  annotation_,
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
FROM {{ ref('stg_act_hi_op_log') }}
ORDER BY id_, valid_from
