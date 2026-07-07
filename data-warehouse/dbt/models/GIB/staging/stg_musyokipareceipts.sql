-- source: GIB.tq_gis.musyokipareceipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno')    AS polno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptno') AS receiptno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paamount')  AS paamount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'receiptamount') AS receiptamount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'musyokipareceipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
