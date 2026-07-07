-- source: GIB.tq_gis.tqc_system_reportsbkp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description') AS rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file') AS rpt_data_file,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level') AS rpt_applctn_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active') AS rpt_active,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_rsm_code') AS rpt_rsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_order') AS rpt_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_prnt_srv_appl') AS rpt_prnt_srv_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_print_srvc_appl') AS rpt_print_srvc_appl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_system_reportsbkp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
