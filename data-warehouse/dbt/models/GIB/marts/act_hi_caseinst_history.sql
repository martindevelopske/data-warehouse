-- source: stg_act_hi_caseinst  pk: id_
SELECT
  id_,
  case_inst_id_,
  business_key_,
  case_def_id_,
  create_time_,
  close_time_,
  duration_,
  state_,
  create_user_id_,
  super_case_instance_id_,
  super_process_instance_id_,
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
FROM {{ ref('stg_act_hi_caseinst') }}
ORDER BY id_, valid_from
