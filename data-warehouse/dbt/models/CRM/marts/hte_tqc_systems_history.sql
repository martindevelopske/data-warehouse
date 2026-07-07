-- source: stg_hte_tqc_systems  pk: rn_
SELECT
  rn_,
  sys_code,
  sys_cou_code,
  sys_kba_code,
  sys_org_code,
  sys_active,
  sys_agn_main_frm_name,
  sys_dbase_password,
  sys_dbase_string,
  sys_dbase_username,
  sys_main_form_name,
  sys_name,
  sys_path,
  sys_reports_path,
  sys_sht_desc,
  sys_signature_path,
  sys_template,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_systems') }}
ORDER BY rn_, valid_from
