-- source: stg_act_hi_procinst  pk: id_
SELECT
  id_,
  proc_inst_id_,
  business_key_,
  proc_def_key_,
  proc_def_id_,
  start_time_,
  end_time_,
  removal_time_,
  duration_,
  start_user_id_,
  start_act_id_,
  end_act_id_,
  super_process_instance_id_,
  root_proc_inst_id_,
  super_case_instance_id_,
  case_inst_id_,
  delete_reason_,
  tenant_id_,
  state_,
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
FROM {{ ref('stg_act_hi_procinst') }}
ORDER BY id_, valid_from
