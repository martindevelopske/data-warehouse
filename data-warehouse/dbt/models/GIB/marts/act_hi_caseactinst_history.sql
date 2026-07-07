-- source: stg_act_hi_caseactinst  pk: id_
SELECT
  id_,
  parent_act_inst_id_,
  case_def_id_,
  case_inst_id_,
  case_act_id_,
  task_id_,
  call_proc_inst_id_,
  call_case_inst_id_,
  case_act_name_,
  case_act_type_,
  create_time_,
  end_time_,
  duration_,
  state_,
  required_,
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
FROM {{ ref('stg_act_hi_caseactinst') }}
ORDER BY id_, valid_from
