-- source: GIB.tq_gis.gin_motor_sec_device_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msdt_code') AS msdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msdt_type') AS msdt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msdt_desc') AS msdt_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_sec_device_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
