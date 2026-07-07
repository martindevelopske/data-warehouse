-- source: GIB.tq_gis.temp_cleaning_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trans_no')  AS trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_msg')  AS err_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_pol_no') AS err_pol_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_cleaning_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
