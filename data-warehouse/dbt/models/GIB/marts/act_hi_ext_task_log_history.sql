-- source: stg_act_hi_ext_task_log  pk: id_
SELECT
  id_,
  timestamp_,
  ext_task_id_,
  retries_,
  topic_name_,
  worker_id_,
  priority_,
  error_msg_,
  error_details_id_,
  act_id_,
  act_inst_id_,
  execution_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  proc_def_id_,
  proc_def_key_,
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
FROM {{ ref('stg_act_hi_ext_task_log') }}
ORDER BY id_, valid_from
