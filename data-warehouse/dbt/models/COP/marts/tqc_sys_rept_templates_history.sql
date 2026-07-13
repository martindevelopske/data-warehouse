-- source: stg_tqc_sys_rept_templates  pk: rpt_tmpl_code
SELECT
  rpt_tmpl_code,
  rpt_tmpl_rpt_code,
  rpt_sys_tmpl_file,
  rpt_tmpl_name,
  rpt_tmpl_description,
  rpt_tmpl_style_file,
  rpt_tmpl_org_code,
  rpt_tmpl_active,
  rpt_sys_xml_file,
  rpt_clnt_xml_file,
  rpt_clnt_tmpl_file,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpt_tmpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_rept_templates') }}
ORDER BY rpt_tmpl_code, valid_from
