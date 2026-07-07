-- source: GIB.tq_gis.gin_cover_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cv_seq_code') AS cv_seq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cv_seq_pro_code') AS cv_seq_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cv_seq_next_no') AS cv_seq_next_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cover_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
