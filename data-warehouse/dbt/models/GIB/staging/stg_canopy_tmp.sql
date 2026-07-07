-- source: GIB.tq_gis.canopy_tmp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pk')        AS pk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'equipment') AS equipment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serial_number') AS serial_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cost')      AS cost,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'canopy_tmp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
