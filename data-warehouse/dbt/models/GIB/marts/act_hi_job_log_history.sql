-- source: stg_act_hi_job_log  pk: id_
SELECT
  id_,
  timestamp_,
  job_id_,
  job_duedate_,
  job_retries_,
  job_priority_,
  job_exception_msg_,
  job_exception_stack_id_,
  job_state_,
  job_def_id_,
  job_def_type_,
  job_def_configuration_,
  act_id_,
  failed_act_id_,
  execution_id_,
  root_proc_inst_id_,
  process_instance_id_,
  process_def_id_,
  process_def_key_,
  deployment_id_,
  sequence_counter_,
  tenant_id_,
  hostname_,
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
FROM {{ ref('stg_act_hi_job_log') }}
ORDER BY id_, valid_from
