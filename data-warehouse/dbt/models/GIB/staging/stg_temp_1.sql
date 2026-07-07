-- source: GIB.tq_gis.temp_1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'actype')   AS actype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stateac')  AS stateac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
