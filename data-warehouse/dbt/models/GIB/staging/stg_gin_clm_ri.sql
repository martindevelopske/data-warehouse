-- source: GIB.tq_gis.gin_clm_ri  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comp_ret')  AS comp_ret,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'treaty_rate') AS treaty_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facc_rate') AS facc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_ri')  AS total_ri,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_ri'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
