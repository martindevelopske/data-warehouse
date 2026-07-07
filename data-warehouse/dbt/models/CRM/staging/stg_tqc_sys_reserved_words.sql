-- source: CRM.tq_crm.tqc_sys_reserved_words  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_code') AS tsrw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_sys_code') AS tsrw_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_tsrc_code') AS tsrw_tsrc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_type') AS tsrw_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_editable') AS tsrw_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_name') AS tsrw_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_desc') AS tsrw_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_reserved_words'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
