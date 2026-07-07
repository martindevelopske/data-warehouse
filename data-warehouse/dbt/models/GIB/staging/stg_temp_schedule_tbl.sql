-- source: GIB.tq_gis.temp_schedule_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asset_code') AS asset_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cost_price') AS cost_price,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pk')        AS pk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_schedule_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
