-- source: CRM.tq_crm.load_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_sht_desc') AS brn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_code') AS brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'region')   AS region,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
