-- source: GIB.tq_gis.heritage_v4_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'heri')     AS heri,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_code') AS cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_descn') AS cla_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspr_code') AS sspr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspr_per_code') AS sspr_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspr_per_sht_desc') AS sspr_per_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_desc') AS per_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'heritage_v4_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
