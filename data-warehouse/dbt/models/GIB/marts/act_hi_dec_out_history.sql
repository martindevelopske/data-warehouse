-- source: stg_act_hi_dec_out  pk: id_
SELECT
  id_,
  dec_inst_id_,
  clause_id_,
  clause_name_,
  rule_id_,
  rule_order_,
  var_name_,
  var_type_,
  bytearray_id_,
  double_,
  long_,
  text_,
  text2_,
  tenant_id_,
  create_time_,
  root_proc_inst_id_,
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
FROM {{ ref('stg_act_hi_dec_out') }}
ORDER BY id_, valid_from
