-- source: GIB.tq_gis.gin_alloc_cert_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_code') AS acseq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_seq_code') AS acseq_seq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_agn_code') AS acseq_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_brn_code') AS acseq_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_from_no') AS acseq_from_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acseq_to_no') AS acseq_to_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_alloc_cert_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
