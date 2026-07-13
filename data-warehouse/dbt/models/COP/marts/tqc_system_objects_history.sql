-- source: stg_tqc_system_objects  pk: obj_code
SELECT
  obj_code,
  obj_sys_code,
  obj_name,
  obj_ot_code,
  obj_help,
  obj_label,
  obj_file_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY obj_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_objects') }}
ORDER BY obj_code, valid_from
