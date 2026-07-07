-- source: GIB.tq_gis.gin_web_rpts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpt_code') AS prpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpt_prpty_code') AS prpt_prpty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpt_bind_code') AS prpt_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpt_sect_code') AS prpt_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpt_script_type') AS prpt_script_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpt_output_type') AS prpt_output_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpt_template_name') AS prpt_template_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_rpts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
