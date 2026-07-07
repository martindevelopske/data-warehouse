-- source: GIB.tq_gis.pamsk  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno')    AS polno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uw')        AS uw,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curruwr')   AS curruwr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amnt')      AS amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trtype')   AS trtype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'matcamnt')  AS matcamnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountno') AS accountno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batno')     AS batno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyear')    AS uwyear,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pamsk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
