-- source: CRM.tq_crm.tqc_communication_modes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'communication_mode_id') AS communication_mode_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'communication_mode_name') AS communication_mode_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'communication_mode_desc') AS communication_mode_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_communication_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
