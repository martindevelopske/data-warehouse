-- source: GIB.tq_gis.gin_policy_seq  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pseq_pol_prefix') AS pseq_pol_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pseq_brn_code') AS pseq_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pseq_uwyr') AS pseq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pseq_pol_seq') AS pseq_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pseq_clm_seq') AS pseq_clm_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pseq_end_seq') AS pseq_end_seq,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_policy_seq'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
