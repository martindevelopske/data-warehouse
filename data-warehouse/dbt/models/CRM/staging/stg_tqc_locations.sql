-- source: CRM.tq_crm.tqc_locations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_code')  AS loc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_twn_code') AS loc_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_sht_desc') AS loc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_name') AS loc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_landmark') AS loc_landmark,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_locations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
