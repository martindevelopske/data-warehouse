-- source: COP.tq_crm.tqc_currencies_jkk  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_code')) AS cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_SYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_SYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_symbol')) AS cur_symbol,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_desc')) AS cur_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_RND'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUR_RND'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_rnd')) AS cur_rnd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_NUM_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_NUM_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_num_word')) AS cur_num_word,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_DECIMAL_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_DECIMAL_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_decimal_word')) AS cur_decimal_word,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GET_EXCHANGE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GET_EXCHANGE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'get_exchange_rate')) AS get_exchange_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_WEB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_WEB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_web_default')) AS cur_web_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_UPDATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_UPDATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_updated_date')) AS cur_updated_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_date')) AS cur_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_iso3')) AS cur_iso3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_ISO2'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_ISO2'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_iso2')) AS cur_iso2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_REF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_REF'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_ref')) AS cur_ref,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_currencies_jkk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
