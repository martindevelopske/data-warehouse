-- source: stg_tqc_system_object_privs  pk: sop_obj_code
SELECT
  sop_obj_code,
  sop_srl_code,
  sop_insert,
  sop_delete,
  sop_select,
  sop_update,
  sop_execute,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sop_obj_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_object_privs') }}
ORDER BY sop_obj_code, valid_from
