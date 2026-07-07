-- source: CRM.tq_crm.tqc_modulesbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_code')  AS mod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_id')   AS mod_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_label') AS mod_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_label_json') AS mod_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_is_visible') AS mod_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_order') AS mod_order,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_modulesbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
