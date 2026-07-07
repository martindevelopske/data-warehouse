-- source: GIB.tq_gis.gin_agency_web_log_responses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_code')  AS awl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_response_desc') AS awl_response_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_response_status') AS awl_response_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_trans_date') AS awl_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_created_date') AS awl_created_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_log_responses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
