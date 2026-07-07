-- source: GIB.tq_gis.gin_group_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gs_code')   AS gs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gs_name')  AS gs_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gs_wprodc_code') AS gs_wprodc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'is_group_type') AS is_group_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gs_plan_location') AS gs_plan_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_group_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
