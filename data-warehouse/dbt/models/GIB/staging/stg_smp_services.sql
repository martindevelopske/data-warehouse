-- source: GIB.tq_gis.smp_services  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'type')      AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clsid')    AS clsid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intname')  AS intname,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_services'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
