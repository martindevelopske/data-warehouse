-- source: GIB.tq_gis.gin_workmen_tariffs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wt_category') AS wt_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wt_limit')  AS wt_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wt_desc')  AS wt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wt_code')   AS wt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wt_rate')   AS wt_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_workmen_tariffs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
