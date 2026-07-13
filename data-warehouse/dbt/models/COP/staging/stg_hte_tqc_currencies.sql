-- source: COP.tq_crm.hte_tqc_currencies  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_RND'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUR_RND'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_rnd')) AS cur_rnd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_code')) AS cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_date')) AS cur_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_date')) AS cur_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_by')) AS cur_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_DECIMAL_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_DECIMAL_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_decimal_word')) AS cur_decimal_word,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_desc')) AS cur_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_modified_by')) AS cur_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_NUM_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_NUM_WORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_num_word')) AS cur_num_word,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_SYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_SYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_symbol')) AS cur_symbol,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUR_WEB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUR_WEB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'cur_web_default')) AS cur_web_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
