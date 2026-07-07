-- source: CRM.tq_crm.tqc_specializations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spz_code')  AS spz_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spz_sht_desc') AS spz_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spz_name') AS spz_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spz_occ_code') AS spz_occ_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_specializations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
