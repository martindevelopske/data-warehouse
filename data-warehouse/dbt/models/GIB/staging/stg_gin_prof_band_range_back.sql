-- source: GIB.tq_gis.gin_prof_band_range_back  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rng_from')  AS rng_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rng_to')    AS rng_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rng_prof_id') AS rng_prof_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rng_code')  AS rng_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prof_band_range_back'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
