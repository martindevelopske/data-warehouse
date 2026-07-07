-- source: CRM.tq_crm.hte_tqc_brnch_divisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_brn_code') AS bdiv_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_code') AS bdiv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_div_code') AS bdiv_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdiv_wef') AS bdiv_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdiv_wet') AS bdiv_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_brnch_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
