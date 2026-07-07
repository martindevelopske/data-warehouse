-- source: CRM.tq_crm.tqc_currencies_jkk  topic: CRM_tq_crm_reference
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
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_currencies_jkk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
