-- source: stg_tqc_systems  pk: sys_code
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
  sys_kba_code,
  sys_signature_path,
  sys_template,
  sys_reports_path,
  sys_cou_code,
  sys_created_by,
  sys_created_date,
  sys_modified_by,
  sys_modified_date,
  sys_is_core,
  sys_grp_code,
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
FROM {{ ref('stg_tqc_systems') }}
ORDER BY sys_code, valid_from
