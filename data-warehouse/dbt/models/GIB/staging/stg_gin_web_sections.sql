-- source: GIB.tq_gis.gin_web_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_code') AS sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_sht_desc') AS sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_desc') AS sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_cla_code') AS sect_cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_type') AS sect_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_excess_details') AS sect_excess_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_web_desc') AS sect_web_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_dtl_desc') AS sect_dtl_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_report_name') AS sect_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_schengen') AS sect_schengen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_student') AS sect_student,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
