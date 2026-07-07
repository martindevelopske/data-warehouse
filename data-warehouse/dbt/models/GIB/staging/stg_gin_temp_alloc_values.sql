-- source: GIB.tq_gis.gin_temp_alloc_values  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tem_code')  AS tem_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tem_alloc_value') AS tem_alloc_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tem_selected') AS tem_selected,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tem_transno') AS tem_transno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tem_user') AS tem_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_temp_alloc_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
