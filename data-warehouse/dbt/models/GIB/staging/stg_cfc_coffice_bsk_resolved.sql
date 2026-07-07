-- source: GIB.tq_gis.cfc_coffice_bsk_resolved  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtno')     AS pdtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jvcno')    AS jvcno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rowno')     AS rowno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcd_no')    AS rcd_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_status') AS load_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destiny')  AS destiny,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem_code') AS prem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno_new') AS polno_new,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_coffice_bsk_resolved'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
