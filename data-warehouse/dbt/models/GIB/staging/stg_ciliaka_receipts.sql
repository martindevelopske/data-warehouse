-- source: GIB.tq_gis.ciliaka_receipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcptno')   AS rcptno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcptdate') AS rcptdate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcptamount') AS rcptamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ciliaka_receipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
