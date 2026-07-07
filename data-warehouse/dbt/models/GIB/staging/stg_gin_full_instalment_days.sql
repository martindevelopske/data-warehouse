-- source: GIB.tq_gis.gin_full_instalment_days  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id_instlmt_day') AS id_instlmt_day,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_full_instalment_days'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
