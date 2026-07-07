-- source: GIB.tq_gis.gin_dbcr_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbcr_seq_code') AS dbcr_seq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbcr_seq_type') AS dbcr_seq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbcr_seq_no_type') AS dbcr_seq_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbcr_seq_brn') AS dbcr_seq_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbcr_seq_uwyr') AS dbcr_seq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbcr_seq_next_no') AS dbcr_seq_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbcr_seq_pro_prefix') AS dbcr_seq_pro_prefix,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dbcr_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
