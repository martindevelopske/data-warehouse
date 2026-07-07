-- source: GIB.tq_gis.gin_web_travel_sect_group_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtgm_code') AS wtgm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtgm_sect_code') AS wtgm_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtgm_scl_code') AS wtgm_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtgm_tsg_code') AS wtgm_tsg_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_travel_sect_group_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
