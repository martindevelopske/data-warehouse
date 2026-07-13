-- source: stg_tqc_system_reports  pk: rpt_code
SELECT
  rpt_code,
  rpt_sys_code,
  rpt_name,
  rpt_description,
  rpt_data_file,
  rpt_applctn_level,
  rpt_active,
  rpt_rsm_code,
  rpt_order,
  rpt_prnt_srv_appl,
  rpt_print_srvc_appl,
  rpt_sht_desc,
  rpt_update,
  rpt_visible,
  rpt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_reports') }}
ORDER BY rpt_code, valid_from
