-- source: GIB.tq_gis.hte_gin_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_cla_code') AS sect_cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_type') AS sect_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_code') AS sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_sht_desc') AS sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_desc') AS sect_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_excess_details') AS sect_excess_details,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
