-- source: CRM.tq_crm.tqc_agency_ratings_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_code')  AS arl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_rorg_code') AS arl_rorg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_ors_code') AS arl_ors_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_ratings_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
