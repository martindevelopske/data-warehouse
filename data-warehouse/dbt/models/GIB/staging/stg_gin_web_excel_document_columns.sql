-- source: GIB.tq_gis.gin_web_excel_document_columns  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gdc_code')  AS gdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gdc_gd_code') AS gdc_gd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gdc_name') AS gdc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gdc_object_name') AS gdc_object_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gdc_data_type') AS gdc_data_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_excel_document_columns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
