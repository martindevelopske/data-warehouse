-- source: CRM.tq_crm.tqc_currencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_code')  AS cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_symbol') AS cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_desc') AS cur_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_rnd')   AS cur_rnd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_num_word') AS cur_num_word,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_decimal_word') AS cur_decimal_word,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'get_exchange_rate') AS get_exchange_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_web_default') AS cur_web_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_updated_date') AS cur_updated_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_date') AS cur_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_iso3') AS cur_iso3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_iso2') AS cur_iso2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_ref')  AS cur_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_display_order') AS cur_display_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_by') AS cur_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_by') AS cur_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_date') AS cur_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
