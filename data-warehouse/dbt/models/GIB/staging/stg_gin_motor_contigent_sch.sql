-- source: GIB.tq_gis.gin_motor_contigent_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcs_code')  AS mcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcs_ipu_code') AS mcs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcs_vehicle_covered') AS mcs_vehicle_covered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_contigent_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
