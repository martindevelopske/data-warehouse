-- source: GIB.tq_gis.gin_claim_seq  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cseq_cmb_prefix') AS cseq_cmb_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cseq_brn_code') AS cseq_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cseq_uwyr') AS cseq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cseq_clm_seq') AS cseq_clm_seq,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_seq'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
