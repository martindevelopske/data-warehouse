-- source: CRM.tq_crm.fms_sl_op_balances  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_code')  AS sob_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_sla_code') AS sob_sla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sob_year') AS sob_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sob_period') AS sob_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_op_bal') AS sob_op_bal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sob_as_at') AS sob_as_at,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_org_code') AS sob_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sob_sys_manual') AS sob_sys_manual,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'fms_sl_op_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
