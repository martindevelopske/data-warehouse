-- source: stg_act_hi_decinst  pk: id_
SELECT
  id_,
  dec_def_id_,
  dec_def_key_,
  dec_def_name_,
  proc_def_key_,
  proc_def_id_,
  proc_inst_id_,
  case_def_key_,
  case_def_id_,
  case_inst_id_,
  act_inst_id_,
  act_id_,
  eval_time_,
  removal_time_,
  collect_value_,
  user_id_,
  root_dec_inst_id_,
  root_proc_inst_id_,
  dec_req_id_,
  dec_req_key_,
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
FROM {{ ref('stg_act_hi_decinst') }}
ORDER BY id_, valid_from
