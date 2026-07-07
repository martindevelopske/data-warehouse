-- source: CRM.tq_crm.tqc_kb_topics  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_id')   AS tkbt_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_order') AS tkbt_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tkbt_sht_desc') AS tkbt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tkbt_desc') AS tkbt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_parent_id') AS tkbt_parent_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_kb_topics'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
