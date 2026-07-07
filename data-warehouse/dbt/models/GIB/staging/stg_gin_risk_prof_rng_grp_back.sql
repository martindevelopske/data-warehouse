-- source: GIB.tq_gis.gin_risk_prof_rng_grp_back  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'prof_id')  AS prof_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prof_name') AS prof_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_prof_rng_grp_back'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
