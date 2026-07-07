-- source: stg_act_ge_bytearray  pk: id_
SELECT
  id_,
  rev_,
  name_,
  deployment_id_,
  bytes_,
  generated_,
  tenant_id_,
  type_,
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
FROM {{ ref('stg_act_ge_bytearray') }}
ORDER BY id_, valid_from
