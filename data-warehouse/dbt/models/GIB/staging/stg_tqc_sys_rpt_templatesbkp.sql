-- source: GIB.tq_gis.tqc_sys_rpt_templatesbkp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_code') AS rpt_tmpl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_rpt_code') AS rpt_tmpl_rpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_file') AS rpt_tmpl_file,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_name') AS rpt_tmpl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_description') AS rpt_tmpl_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_style_file') AS rpt_tmpl_style_file,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_tmpl_org_code') AS rpt_tmpl_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_tmpl_active') AS rpt_tmpl_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_rpt_templatesbkp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
