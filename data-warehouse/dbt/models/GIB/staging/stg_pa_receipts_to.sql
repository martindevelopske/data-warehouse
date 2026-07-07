-- source: GIB.tq_gis.pa_receipts_to  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno_new') AS polno_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_da') AS receipt_da,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'premcode') AS premcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rownumber') AS rownumber,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_receipts_to'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
