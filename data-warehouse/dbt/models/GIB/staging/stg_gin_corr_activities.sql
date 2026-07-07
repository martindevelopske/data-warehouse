-- source: GIB.tq_gis.gin_corr_activities  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cra_code')  AS cra_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cra_activity') AS cra_activity,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_corr_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
