-- source: GIB.tq_gis.api_web_logs_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pwl_code')  AS pwl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_identifier') AS pwl_identifier,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_date') AS pwl_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_agnt_sht_desc') AS pwl_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_trans_type') AS pwl_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_api_ref') AS pwl_api_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_api_remarks') AS pwl_api_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwl_process_status') AS pwl_process_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_logs_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
