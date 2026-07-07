-- source: CRM.tq_crm.tqc_territories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ter_code')  AS ter_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ter_sht_desc') AS ter_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ter_name') AS ter_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_territories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
