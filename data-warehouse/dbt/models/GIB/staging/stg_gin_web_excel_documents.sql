-- source: GIB.tq_gis.gin_web_excel_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gd_code')   AS gd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gd_sht_desc') AS gd_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gd_name')  AS gd_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_excel_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
