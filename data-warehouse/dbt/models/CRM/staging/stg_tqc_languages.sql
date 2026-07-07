-- source: CRM.tq_crm.tqc_languages  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lang_code') AS lang_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lang_sht_desc') AS lang_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lang_desc') AS lang_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lang_bundle') AS lang_bundle,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_languages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
