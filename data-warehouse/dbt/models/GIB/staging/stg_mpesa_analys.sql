-- source: GIB.tq_gis.mpesa_analys  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'modew')    AS modew,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpesadate') AS mpesadate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ref_no')   AS ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'narration') AS narration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_analys'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
