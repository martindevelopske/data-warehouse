-- source: stg_act_hi_comment  pk: id_
SELECT
  id_,
  type_,
  time_,
  user_id_,
  task_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  action_,
  message_,
  full_msg_,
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
FROM {{ ref('stg_act_hi_comment') }}
ORDER BY id_, valid_from
