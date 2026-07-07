-- source: CRM.tq_crm.tqc_states  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_code')  AS sts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_cou_code') AS sts_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_sht_desc') AS sts_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_name') AS sts_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_aims_code') AS sts_aims_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_fetched_from_aims') AS sts_fetched_from_aims,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_created_by') AS sts_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_created_date') AS sts_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_modified_by') AS sts_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sts_modified_date') AS sts_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_date') AS twn_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_by') AS twn_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_date') AS twn_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_by') AS twn_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_states'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
