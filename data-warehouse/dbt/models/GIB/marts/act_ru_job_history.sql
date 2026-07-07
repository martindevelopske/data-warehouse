-- source: stg_act_ru_job  pk: id_
SELECT
  id_,
  rev_,
  type_,
  lock_exp_time_,
  lock_owner_,
  exclusive_,
  execution_id_,
  root_proc_inst_id_,
  process_instance_id_,
  process_def_id_,
  process_def_key_,
  retries_,
  exception_stack_id_,
  exception_msg_,
  failed_act_id_,
  duedate_,
  repeat_,
  repeat_offset_,
  handler_type_,
  handler_cfg_,
  deployment_id_,
  suspension_state_,
  job_def_id_,
  priority_,
  sequence_counter_,
  tenant_id_,
  create_time_,
  last_failure_log_id_,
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
FROM {{ ref('stg_act_ru_job') }}
ORDER BY id_, valid_from
