-- source: CRM.tq_crm.tqc_mob_pymnt_types_prefixes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mptp_code') AS mptp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mptp_mob_no_prefix') AS mptp_mob_no_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mptp_mpt_code') AS mptp_mpt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_mob_pymnt_types_prefixes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
