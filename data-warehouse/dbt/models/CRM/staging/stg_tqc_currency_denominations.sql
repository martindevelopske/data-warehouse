-- source: CRM.tq_crm.tqc_currency_denominations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_code')  AS cud_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_cur_code') AS cud_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_value') AS cud_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cud_name') AS cud_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cud_wef')  AS cud_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_currency_denominations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
