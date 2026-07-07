-- source: stg_act_ru_case_execution  pk: id_
SELECT
  id_,
  rev_,
  case_inst_id_,
  super_case_exec_,
  super_exec_,
  business_key_,
  parent_id_,
  case_def_id_,
  act_id_,
  prev_state_,
  current_state_,
  required_,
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
FROM {{ ref('stg_act_ru_case_execution') }}
ORDER BY id_, valid_from
