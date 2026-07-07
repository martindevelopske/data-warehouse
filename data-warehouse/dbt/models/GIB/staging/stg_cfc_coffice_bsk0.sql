-- source: GIB.tq_gis.cfc_coffice_bsk0  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcd_sno')   AS rcd_sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtno')     AS pdtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jvcno')    AS jvcno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_coffice_bsk0'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
