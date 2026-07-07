-- source: CRM.tq_crm.tqc_ecm_docs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_code')   AS ed_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_sdt_code') AS ed_sdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_sht_desc') AS ed_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_desc')  AS ed_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_ecm_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
