-- source: CRM.tq_crm.tqc_courts_name  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctn_code')  AS ctn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_sht_desc') AS ctn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_name') AS ctn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_location') AS ctn_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_courts_name'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
