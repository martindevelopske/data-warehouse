-- source: GIB.tq_gis.ri_balance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentname') AS agentname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kshamount') AS kshamount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdamount') AS usdamount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agentcode') AS agentcode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ri_balance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
