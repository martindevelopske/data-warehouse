-- source: GIB.tq_gis.gin_generated_sequences  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gseq_code') AS gseq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gseq_type') AS gseq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gseq_no_type') AS gseq_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gseq_brn')  AS gseq_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gseq_uwyr') AS gseq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gseq_seq_no') AS gseq_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gseq_pro_prefix') AS gseq_pro_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gseq_seq_used') AS gseq_seq_used,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gseq_pol_policy_no') AS gseq_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_generated_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
