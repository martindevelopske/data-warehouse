-- source: GIB.tq_gis.pa_receipts_on_acc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rowno')     AS rowno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nameofinsured') AS nameofinsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premiumpaid') AS premiumpaid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptno') AS receiptno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_receipts_on_acc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
