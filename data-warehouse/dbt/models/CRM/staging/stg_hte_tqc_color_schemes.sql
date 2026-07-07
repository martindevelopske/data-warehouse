-- source: CRM.tq_crm.hte_tqc_color_schemes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'col_scheme_code') AS col_scheme_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'col_scheme_colors') AS col_scheme_colors,
  JSONExtractString(if(op = 'd', before_data, after_data), 'col_scheme_name') AS col_scheme_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_color_schemes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
