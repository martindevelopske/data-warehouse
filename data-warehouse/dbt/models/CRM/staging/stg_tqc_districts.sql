-- source: CRM.tq_crm.tqc_districts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_code') AS dist_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_cou_code') AS dist_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dist_sht_desc') AS dist_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dist_name') AS dist_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_sts_code') AS dist_sts_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dist_fetched_from_aims') AS dist_fetched_from_aims,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_districts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
