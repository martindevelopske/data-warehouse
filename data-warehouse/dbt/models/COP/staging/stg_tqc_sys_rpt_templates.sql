-- source: COP.tq_crm.tqc_sys_rpt_templates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_TMPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_code')) AS rpt_tmpl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_TMPL_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_rpt_code')) AS rpt_tmpl_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TMPL_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_file')) AS rpt_tmpl_file,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TMPL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_name')) AS rpt_tmpl_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TMPL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_description')) AS rpt_tmpl_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_STYLE_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TMPL_STYLE_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_style_file')) AS rpt_tmpl_style_file,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_TMPL_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_org_code')) AS rpt_tmpl_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TMPL_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TMPL_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_active')) AS rpt_tmpl_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_rpt_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
