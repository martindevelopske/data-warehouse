-- source: GIB.tq_gis.gin_prof_band_grp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pro_rng_id') AS pro_rng_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_rng_name') AS pro_rng_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prof_band_grp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
