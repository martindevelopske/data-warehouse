-- source: GIB.tq_gis.smconfiguration  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'attribute') AS attribute,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value')    AS value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smconfiguration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
