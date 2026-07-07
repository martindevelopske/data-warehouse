-- source: GIB.tq_gis.gin_alloc_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_code') AS aseq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_seq_code') AS aseq_seq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_agn_code') AS aseq_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_brn_code') AS aseq_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_from_no') AS aseq_from_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aseq_to_no') AS aseq_to_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aseq_seq_by') AS aseq_seq_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aseq_date') AS aseq_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_alloc_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
