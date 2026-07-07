-- source: GIB.tq_gis.gin_sequences020120  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_code')  AS seq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seq_type') AS seq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seq_no_type') AS seq_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_brn')   AS seq_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_uwyr')  AS seq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_next_no') AS seq_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seq_pro_prefix') AS seq_pro_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_cou_code') AS seq_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_reg')   AS seq_reg,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_month') AS seq_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seq_date')  AS seq_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sequences020120'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
