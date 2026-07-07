-- source: GIB.tq_gis.gin_web_currencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_code')  AS cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_symbol') AS cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_desc') AS cur_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cur_rnd')   AS cur_rnd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_num_word') AS cur_num_word,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_decimal_word') AS cur_decimal_word,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_web_default') AS cur_web_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_created_date') AS cur_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cur_updated_date') AS cur_updated_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
