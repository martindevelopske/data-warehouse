-- source: GIB.tq_gis.debtorsummary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_no') AS account_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_premium') AS net_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settlement') AS settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossbalance') AS grossbalance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'debtorsummary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
