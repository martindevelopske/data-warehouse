-- source: GIB.tq_gis.gin_alloc_sequences_disabled  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dis_seq_code') AS dis_seq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dis_seq_aseq_code') AS dis_seq_aseq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dis_seq_desc') AS dis_seq_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dis_seq_user') AS dis_seq_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dis_seq_date') AS dis_seq_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dis_seq_from') AS dis_seq_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dis_seq_to') AS dis_seq_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_alloc_sequences_disabled'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
