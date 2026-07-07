-- source: CRM.tq_crm.tqc_sys_mod_subunits  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_code') AS tsms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_tsm_code') AS tsms_tsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsms_sht_desc') AS tsms_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsms_desc') AS tsms_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_order') AS tsms_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_prod_code') AS tsms_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_mod_subunits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
