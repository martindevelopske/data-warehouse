-- source: stg_tqc_menu  pk: menu_code
SELECT
  menu_code,
  menu_sys_code,
  menu_name,
  menu_label,
  menu_type,
  menu_obj_code,
  menu_menu_code,
  menu_org_type_show,
  menu_brk_label,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY menu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_menu') }}
ORDER BY menu_code, valid_from
