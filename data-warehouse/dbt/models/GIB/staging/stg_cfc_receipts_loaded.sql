-- source: GIB.tq_gis.cfc_receipts_loaded  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'anv')      AS anv,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'premcode') AS premcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recieve_month') AS recieve_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rc_for_month') AS rc_for_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem_code') AS prem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_status') AS load_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rownumber') AS rownumber,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_receipts_loaded'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
