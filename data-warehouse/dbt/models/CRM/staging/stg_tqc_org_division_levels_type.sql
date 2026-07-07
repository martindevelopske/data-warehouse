-- source: CRM.tq_crm.tqc_org_division_levels_type  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_sys_code') AS dlt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_desc') AS dlt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_act_code') AS dlt_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_code_val') AS dlt_code_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_type') AS dlt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_code')  AS dlt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_head_act_code') AS dlt_head_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_int_code') AS dlt_int_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_pay_intermediary') AS dlt_pay_intermediary,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_division_levels_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
