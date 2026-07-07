-- source: GIB.tq_gis.gin_not_recovering_reasons  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nrr_code')  AS nrr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nrr_value') AS nrr_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_not_recovering_reasons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
