-- source: CRM.tq_crm.hte_tqc_currencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_rnd')   AS cur_rnd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_code')  AS cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_date') AS cur_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_date') AS cur_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_by') AS cur_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_decimal_word') AS cur_decimal_word,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_desc') AS cur_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_by') AS cur_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_num_word') AS cur_num_word,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_symbol') AS cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_web_default') AS cur_web_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
