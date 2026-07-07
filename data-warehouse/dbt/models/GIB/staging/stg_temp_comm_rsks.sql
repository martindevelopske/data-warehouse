-- source: GIB.tq_gis.temp_comm_rsks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcr_code')  AS tcr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcr_reg')  AS tcr_reg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcr_make') AS tcr_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcr_value') AS tcr_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_comm_rsks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
