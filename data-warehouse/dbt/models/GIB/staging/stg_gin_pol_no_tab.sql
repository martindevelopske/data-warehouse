-- source: GIB.tq_gis.gin_pol_no_tab  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gin_pol_no_sequence') AS gin_pol_no_sequence,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_no_tab'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
