-- source: CRM.tq_crm.tqc_incident_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inct_code') AS inct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inct_sht_desc') AS inct_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inct_desc') AS inct_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inct_owner') AS inct_owner,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_incident_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
