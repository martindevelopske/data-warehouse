-- source: GIB.tq_gis.gin_spare_parts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_code')  AS spt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_desc') AS spt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_lower_limit') AS spt_lower_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_upper_limit') AS spt_upper_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_vmod_code') AS spt_vmod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_spare_parts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
