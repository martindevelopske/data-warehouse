-- source: GIB.tq_gis.new_temp_bl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rno')       AS rno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cowner')   AS cowner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewal_date') AS renewal_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_type') AS policy_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_no')   AS reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cover')    AS cover,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sum_insured') AS sum_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_temp_bl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
