-- source: CRM.tq_crm.tqc_subdivisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdiv_code') AS sdiv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdiv_name') AS sdiv_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdiv_sht_desc') AS sdiv_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdiv_div_code') AS sdiv_div_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_subdivisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
