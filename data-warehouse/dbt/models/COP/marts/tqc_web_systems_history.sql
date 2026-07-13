-- source: stg_tqc_web_systems  pk: sys_code
SELECT
  sys_code,
  sys_sht_desc,
  sys_name,
  sys_main_form_name,
  sys_active,
  sys_dbase_username,
  sys_dbase_password,
  sys_dbase_string,
  sys_path,
  sys_org_code,
  sys_agn_main_frm_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_systems') }}
ORDER BY sys_code, valid_from
