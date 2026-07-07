-- source: GIB.tq_gis.cfc_prem_all_inout  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'premcode') AS premcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem_code') AS prem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_status') AS load_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destiny')  AS destiny,
  JSONExtractString(if(op = 'd', before_data, after_data), 'origin_tab') AS origin_tab,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'other_sno') AS other_sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other_rcpt') AS other_rcpt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_prem_all_inout'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
