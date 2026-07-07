-- source: GIB.tq_gis.vehicle_codes_kra  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'desc_name') AS desc_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'vehicle_codes_kra'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
