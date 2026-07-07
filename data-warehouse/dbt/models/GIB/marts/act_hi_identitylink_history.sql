-- source: stg_act_hi_identitylink  pk: id_
SELECT
  id_,
  timestamp_,
  type_,
  user_id_,
  group_id_,
  task_id_,
  root_proc_inst_id_,
  proc_def_id_,
  operation_type_,
  assigner_id_,
  proc_def_key_,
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
FROM {{ ref('stg_act_hi_identitylink') }}
ORDER BY id_, valid_from
