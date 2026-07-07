-- source: GIB.tq_gis.gin_sequences_bak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_code') AS seqbk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seqbk_type') AS seqbk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seqbk_no_type') AS seqbk_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_brn') AS seqbk_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_uwyr') AS seqbk_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_next_no') AS seqbk_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seqbk_pro_prefix') AS seqbk_pro_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_cou_code') AS seqbk_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seqbk_reg') AS seqbk_reg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sequences_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
