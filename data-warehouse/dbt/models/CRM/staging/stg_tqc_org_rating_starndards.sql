-- source: CRM.tq_crm.tqc_org_rating_starndards  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ors_code')  AS ors_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ors_desc') AS ors_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ors_rorg_code') AS ors_rorg_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_rating_starndards'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
