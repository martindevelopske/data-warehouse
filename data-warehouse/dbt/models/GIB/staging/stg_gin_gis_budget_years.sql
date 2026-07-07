-- source: GIB.tq_gis.gin_gis_budget_years  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gby_code')  AS gby_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gby_uwyr')  AS gby_uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_budget_years'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
