-- source: GIB.tq_gis.johnpareceipts2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rectype')  AS rectype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcptno')   AS rcptno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'papremium') AS papremium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'overallrcptamt') AS overallrcptamt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'johnpareceipts2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
