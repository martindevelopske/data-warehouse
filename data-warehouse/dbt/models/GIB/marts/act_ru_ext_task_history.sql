-- source: stg_act_ru_ext_task  pk: id_
SELECT
  id_,
  rev_,
  worker_id_,
  topic_name_,
  retries_,
  error_msg_,
  error_details_id_,
  lock_exp_time_,
  create_time_,
  suspension_state_,
  execution_id_,
  proc_inst_id_,
  proc_def_id_,
  proc_def_key_,
  act_id_,
  act_inst_id_,
  tenant_id_,
  priority_,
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
FROM {{ ref('stg_act_ru_ext_task') }}
ORDER BY id_, valid_from
