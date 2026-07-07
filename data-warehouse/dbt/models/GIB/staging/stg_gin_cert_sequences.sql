-- source: GIB.tq_gis.gin_cert_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_seq_code') AS cs_seq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_seq_type') AS cs_seq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_seq_no_type') AS cs_seq_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_seq_brn') AS cs_seq_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_seq_uwyr') AS cs_seq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_seq_next_no') AS cs_seq_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_seq_pro_prefix') AS cs_seq_pro_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_seq_covt_code') AS cs_seq_covt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
