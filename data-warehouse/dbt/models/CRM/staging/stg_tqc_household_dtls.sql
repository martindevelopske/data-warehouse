-- source: CRM.tq_crm.tqc_household_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hhd_id')    AS hhd_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hhd_hh_id') AS hhd_hh_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hhd_clnt_code') AS hhd_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_household_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
