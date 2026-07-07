-- source: stg_act_ru_execution  pk: id_
SELECT
  id_,
  rev_,
  root_proc_inst_id_,
  proc_inst_id_,
  business_key_,
  parent_id_,
  proc_def_id_,
  super_exec_,
  super_case_exec_,
  case_inst_id_,
  act_id_,
  act_inst_id_,
  is_active_,
  is_concurrent_,
  is_scope_,
  is_event_scope_,
  suspension_state_,
  cached_ent_state_,
  sequence_counter_,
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
FROM {{ ref('stg_act_ru_execution') }}
ORDER BY id_, valid_from
