-- source: stg_object_privs  pk: op_for_obj_id
SELECT
  op_for_obj_id,
  op_rol_id,
  op_insert,
  op_delete,
  op_select,
  op_update,
  op_execute,
  op_obj_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY op_for_obj_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_object_privs') }}
ORDER BY op_for_obj_id, valid_from
