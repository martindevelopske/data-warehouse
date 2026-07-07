-- source: stg_act_hi_varinst  pk: id_
SELECT
  id_,
  proc_def_key_,
  proc_def_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  execution_id_,
  act_inst_id_,
  case_def_key_,
  case_def_id_,
  case_inst_id_,
  case_execution_id_,
  task_id_,
  name_,
  var_type_,
  create_time_,
  rev_,
  bytearray_id_,
  double_,
  long_,
  text_,
  text2_,
  tenant_id_,
  state_,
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
FROM {{ ref('stg_act_hi_varinst') }}
ORDER BY id_, valid_from
