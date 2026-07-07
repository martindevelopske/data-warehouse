-- source: GIB.tq_gis.claims_receipt  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipttype') AS receipttype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'receiptamount') AS receiptamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receivedfrom') AS receivedfrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptdate') AS receiptdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptno') AS receiptno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'peril')     AS peril,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_receipt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
